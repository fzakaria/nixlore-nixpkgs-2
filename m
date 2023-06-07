From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-02
Date: Wed, 07 Jun 2023 11:29:20 +0000
Message-ID: <235556.c1580594336@nixpkgs.nixlore.dev>
In-Reply-To: <235556@nixpkgs.nixlore.dev>
References: <235556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235556#issuecomment-1580594336
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know; cross-compilations aren't top-tier targets for us, especially packages that aren't very significant (basic build toolchain).  Some stuff gets built on https://hydra.nixos.org/jobset/nixpkgs/cross-trunk but it's only catching up to this merge now and I don't think your packages are there.

Generally, if you find particular pull request that broke something, it's good to at least mention on it or link.  (I mean, almost all commits in `staging-next*` PRs were originally merged in some small PR.)  Otherwise... opening issues is an option, a cross-compilation label exists, also [chat](https://matrix.to/#/#cross-compiling:nixos.org), but I don't deal with cross stuff normally so perhaps someone else can advise better.

For reading hydra logs for particular derivations, be it failing or succeeding, I'd recommend `nix log -f. bash` (example).
