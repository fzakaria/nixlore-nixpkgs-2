From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 12:03:52 +0000
Message-ID: <172136.rc872327096@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc872212792@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc872212792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872327096
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -1,173 +1,51 @@
> [...]
> -, unixODBC
> -, xkeyboard_config
> -, xorg
> -, zlib
> +{ callPackage
> +, lib
> +, cudaPackages
> +, cudaSupport ? false

Fixed.
