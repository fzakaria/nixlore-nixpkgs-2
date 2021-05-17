From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arc_unpacker: 2019-01-28 -> 2021-05-17, add darwin build
Date: Mon, 17 May 2021 19:09:39 +0000
Message-ID: <123393.c842564760@nixpkgs.nixlore.dev>
In-Reply-To: <123393@nixpkgs.nixlore.dev>
References: <123393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123393#issuecomment-842564760
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64 failure may be due to a problem with the test. Maybe add a `doCheck = !stdenv.isAarch64` for now?
