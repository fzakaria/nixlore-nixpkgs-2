From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trilium: 0.51.2 -> 0.53.2 + update script
Date: Tue, 02 Aug 2022 08:43:24 +0000
Message-ID: <177484.rc935281734@nixpkgs.nixlore.dev>
In-Reply-To: <177484.rc934965143@nixpkgs.nixlore.dev>
References: <177484@nixpkgs.nixlore.dev> <177484.rc934965143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177484#discussion_r935281734
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
> @@ -20,46 +20,47 @@ let
> [...]
>        wrapGAppsHook
> +      copyDesktopItems
>      ];
>  
> -    buildInputs = atomEnv.packages ++ [ gtk3 libxshmfence ];
> +    buildInputs = atomEnv.packages ++ [ libxshmfence ];
> +
> +    desktopItems = [ desktopItem ];

Changed to inline definition.
