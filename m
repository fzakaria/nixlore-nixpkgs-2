From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: Set NSS_USE_64=1 for 64-bit platforms
Date: Tue, 01 Jun 2021 21:17:12 +0000
Message-ID: <125280.c852451792@nixpkgs.nixlore.dev>
In-Reply-To: <125280@nixpkgs.nixlore.dev>
References: <125280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125280#issuecomment-852451792
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an upcoming nss mass rebuild in #123048, so if we get this into the same staging evaluation, we can save one rebuild.
