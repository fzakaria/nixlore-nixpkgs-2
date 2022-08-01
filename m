From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: init at 1.19.0.0
Date: Mon, 01 Aug 2022 14:46:49 +0000
Message-ID: <184413.rc934615647@nixpkgs.nixlore.dev>
In-Reply-To: <184413.r1057425834@nixpkgs.nixlore.dev>
References: <184413@nixpkgs.nixlore.dev> <184413.r1057425834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184413#discussion_r934615647
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scarab/default.nix b/pkgs/games/scarab/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    libSM
> +    fontconfig
> +    gtk3
> +  ];
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    graphicsmagick

~~I believe this should be in `buildInputs` as well.~~

I just realized this is used to convert the icon, you can disregard my comment.
