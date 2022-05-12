From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripser: 1.0.0 -> 1.2.1
Date: Thu, 12 May 2022 12:12:19 +0000
Message-ID: <172686.rc871302620@nixpkgs.nixlore.dev>
In-Reply-To: <172686.patch.14a64f02a588@nixpkgs.nixlore.dev>
References: <172686@nixpkgs.nixlore.dev> <172686.patch.14a64f02a588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172686#discussion_r871302620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/ripser/default.nix b/pkgs/applications/science/math/ripser/default.nix
> @@ -23,25 +22,17 @@ stdenv.mkDerivation {
> [...]
> -    sha256 = "1mw2898s7l29hgajsaf75bs9bjn2sn4g2mvmh41a602jpwp9r0rz";
> +    rev = "v${version}";
> +    sha256 = "sha256-BxmkPQ/nl5cF+xwQMTjXnLgkLgdmT/39y7Kzl2wDfpE=";
>    };
>  
> -  #Patch from dev branch to make compilation work.
> -  #Will be removed when it gets merged into master.
> -  patches = [(fetchurl {

Please remove the unused fetchurl from inputs.
