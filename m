From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desmume: 0.9.11 -> 0.9.11+unstable=2021-09-22
Date: Wed, 29 Sep 2021 08:15:30 +0000
Message-ID: <139835.rc718264759@nixpkgs.nixlore.dev>
In-Reply-To: <139835.patch.0ebf93326430@nixpkgs.nixlore.dev>
References: <139835@nixpkgs.nixlore.dev> <139835.patch.0ebf93326430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139835#discussion_r718264759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/desmume/default.nix b/pkgs/misc/emulators/desmume/default.nix
> @@ -1,45 +1,75 @@
> [...]
> +    "-Db_pie=true"
> +    "-Dopenal=true"
> +    "-Dwifi=true"
> +  ];
>  
> -  meta = {
> +  meta = with lib; {
> +    homepage = "http://www.desmume.com";

``https://www.desmume.com/``
