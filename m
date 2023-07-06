From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pillow: 9.4.0 -> 9.5.0
Date: Thu, 06 Jul 2023 14:04:44 +0000
Message-ID: <241913.rc1254493734@nixpkgs.nixlore.dev>
In-Reply-To: <241913.rc1254483812@nixpkgs.nixlore.dev>
References: <241913@nixpkgs.nixlore.dev> <241913.rc1254483812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241913#discussion_r1254493734
X-GitHub-Login: mweinelt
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

It does, as proposed in that PR.
