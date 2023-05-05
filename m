From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 05 May 2023 11:40:41 +0000
Message-ID: <227914.rc1185993434@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1185784618@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1185784618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1185993434
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -0,0 +1,24 @@
> +{ lib

I not the OP, but I do see that mes copies `lib/linux/x86-mes-gcc/crt*.c` from its distribution.  I'm not sure if that makes this linux specific or not.

edit: Along with `include/linux/x86/syscall.h` and `include/linux/x86/kernel-stat.h`
