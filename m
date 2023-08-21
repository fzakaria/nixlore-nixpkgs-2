From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Mon, 21 Aug 2023 23:38:41 +0000
Message-ID: <250416.c1687202116@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#issuecomment-1687202116
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.texlive.bin.core.__spliced

Oh so it's the packages under `__splicedPackages` that get the splices (well, most of them, not `texlive.bin.core` right now)... Thanks!
