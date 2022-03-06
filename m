From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.oci: 2.56.0 -> 2.60.0, oci-cli: 3.5.0 -> 3.6.0, lexicon: 3.9.0 -> 3.9.4
Date: Sun, 06 Mar 2022 14:23:13 +0000
Message-ID: <163010.c1059971872@nixpkgs.nixlore.dev>
In-Reply-To: <163010@nixpkgs.nixlore.dev>
References: <163010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163010#issuecomment-1059971872
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oci-cli needs to be updated to version 3.5.3 ([check pyproject.toml](https://github.com/oracle/oci-cli/commit/7adcdb983c5d1ec0149b6854bf21f93c73b8c526)).

Tests failed for dnspython. The issue is lexicon looking for version 1.16.0
