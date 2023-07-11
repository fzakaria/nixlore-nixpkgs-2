From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.shap: 0.41.0 -> 0.42.0; fix build
Date: Tue, 11 Jul 2023 15:25:49 +0000
Message-ID: <242776.rc1259906309@nixpkgs.nixlore.dev>
In-Reply-To: <242776.patch.e17146ced571@nixpkgs.nixlore.dev>
References: <242776@nixpkgs.nixlore.dev> <242776.patch.e17146ced571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242776#discussion_r1259906309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slicer/default.nix b/pkgs/development/python-modules/slicer/default.nix
> @@ -11,13 +13,38 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "f5d5f7b45f98d155b9c0ba6554fa9770c6b26d5793a3e77a1030fb56910ebeec";
> +    hash = "sha256-9dX3tF+Y0VW5wLplVPqXcMaybVeTo+d6EDD7VpEOvuw=";
>    };
>  
> +  prePatch = ''

This is one of the correct usecases for prePatch 👍🏼
