From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pillow: 9.4.0 -> 9.5.0
Date: Thu, 06 Jul 2023 13:58:14 +0000
Message-ID: <241913.rc1254483812@nixpkgs.nixlore.dev>
In-Reply-To: <241913.patch.7ff70d5ab3f6@nixpkgs.nixlore.dev>
References: <241913@nixpkgs.nixlore.dev> <241913.patch.7ff70d5ab3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241913#discussion_r1254483812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -12,17 +13,25 @@
> [...]
>      pname = "Pillow";
>      inherit version;
> -    hash = "sha256-ocLXeARI65P7zDeJvzkWqlcg2ULjeUX0BWaAMX8c0j4=";
> +    hash = "sha256-v1SEedM2cm16Ds6252fhefveN4M65CeUYCYxoHDWMPE=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

I guess this replaces https://github.com/NixOS/nixpkgs/pull/228493/files#diff-9c0332007fcf0d311ac6169461edeb3cc3f44e8bae1e891841a677d19c260981R30-R49 ?
