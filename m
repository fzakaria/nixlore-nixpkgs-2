From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pillow: 9.4.0 -> 9.5.0
Date: Thu, 27 Apr 2023 11:18:11 +0000
Message-ID: <228493.rc1179003135@nixpkgs.nixlore.dev>
In-Reply-To: <228493.patch.d0f2ea3f537f@nixpkgs.nixlore.dev>
References: <228493@nixpkgs.nixlore.dev> <228493.patch.d0f2ea3f537f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228493#discussion_r1179003135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -12,17 +12,21 @@
> [...]
>    src = fetchPypi {
>      pname = "Pillow";
>      inherit version;
> -    hash = "sha256-ocLXeARI65P7zDeJvzkWqlcg2ULjeUX0BWaAMX8c0j4=";
> +    hash = "sha256-v1SEedM2cm16Ds6252fhefveN4M65CeUYCYxoHDWMPE=";
>    };
>  
> +  # Reverts 04cf5e2cfc5dc1676efd9f5c8d605ddfccb0f9ee, which prevents pillow from

We can't use fetchpatch with the revert argument?
