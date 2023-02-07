From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: add common/dependencies.nix
Date: Tue, 07 Feb 2023 18:16:52 +0000
Message-ID: <215156.rc1099034827@nixpkgs.nixlore.dev>
In-Reply-To: <215156.patch.951c2fb2ddc7@nixpkgs.nixlore.dev>
References: <215156@nixpkgs.nixlore.dev> <215156.patch.951c2fb2ddc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215156#discussion_r1099034827
X-GitHub-Login: SuperSandro2000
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

I wouldn't mind if we remove as a next step some of those ``? null``s.
