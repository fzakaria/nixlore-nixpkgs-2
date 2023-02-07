From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: add common/dependencies.nix
Date: Tue, 07 Feb 2023 18:21:08 +0000
Message-ID: <215156.rc1099039394@nixpkgs.nixlore.dev>
In-Reply-To: <215156.rc1099034827@nixpkgs.nixlore.dev>
References: <215156@nixpkgs.nixlore.dev> <215156.rc1099034827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215156#discussion_r1099039394
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
> @@ -0,0 +1,92 @@
> [...]
> +, version
> +, buildPackages
> +, targetPackages
> +, texinfo
> +, which
> +, gettext
> +, pkg-config ? null
> +, gnused

i think nulls are being used because of bootstrapping (in default.nix but here in dependencies.nix its to be generic)
