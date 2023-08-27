From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wsl1 Failed to execute process '/nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox'. Reason:
Date: Sun, 27 Aug 2023 23:03:56 +0000
Message-ID: <114332.c1694785241@nixpkgs.nixlore.dev>
In-Reply-To: <114332@nixpkgs.nixlore.dev>
References: <114332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114332#issuecomment-1694785241
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That busybox is the one in https://github.com/NixOS/nixpkgs/blob/18f081cbbfeec96ef834afb8d865cc5ac46c59ef/pkgs/stdenv/linux/bootstrap-files/i686.nix#L2-L5

`/nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), statically linked, stripped`

it's used for x86_64 too https://github.com/NixOS/nixpkgs/blob/18f081cbbfeec96ef834afb8d865cc5ac46c59ef/pkgs/stdenv/linux/bootstrap-files/x86_64.nix#L1-L2

can 32bit not be executed on wsl1 (I think that's wsl1 https://superuser.com/a/1725634) 


Should we even fix wsl1 issues?
