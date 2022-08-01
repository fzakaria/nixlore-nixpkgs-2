From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: init at 1.19.0.0
Date: Mon, 01 Aug 2022 14:45:26 +0000
Message-ID: <184413.rc934614121@nixpkgs.nixlore.dev>
In-Reply-To: <184413.r1057425834@nixpkgs.nixlore.dev>
References: <184413@nixpkgs.nixlore.dev> <184413.r1057425834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184413#discussion_r934614121
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scarab/default.nix b/pkgs/games/scarab/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    gtk3
> +  ];
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    graphicsmagick
> +    wrapGAppsHook
> +    gtk3

This should be in `buildInputs` instead, as no binaries from it get executed during the build.
