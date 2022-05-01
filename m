From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc11 for riscv
Date: Sun, 01 May 2022 11:43:02 +0000
Message-ID: <170991.c1114212230@nixpkgs.nixlore.dev>
In-Reply-To: <170991@nixpkgs.nixlore.dev>
References: <170991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170991#issuecomment-1114212230
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, (a dependency of) `wine` won't build if the default is switched.

I think we may want to treat that as a special case and use GCC 10 in the all-packages.nix entry, or devise a patch per-case for cases like that.
