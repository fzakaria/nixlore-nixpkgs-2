From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Fri, 09 Feb 2024 14:08:51 +0000
Message-ID: <244062.rc1484369358@nixpkgs.nixlore.dev>
In-Reply-To: <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1484369358
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-unwrapped/package.nix b/pkgs/by-name/ba/bambu-unwrapped/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +, verilator
> +, gmpxx
> +, buddy
> +, bash
> +  # 32bit Clang with a supported major version
> +, clangFrontends ? [ pkgsi686Linux.llvmPackages_16 ]
> +  # 32bit GCC with a supported major version
> +, gccFrontends ? [ pkgsi686Linux.gcc8 pkgsi686Linux.gcc6 pkgsi686Linux.gcc7 ]

What's the advantage in having something other than the newest? asking because this will be the only package causing the build of those i686Linux gcc versions .
