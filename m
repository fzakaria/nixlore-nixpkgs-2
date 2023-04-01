From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Sat, 01 Apr 2023 18:18:24 +0000
Message-ID: <223117.rc1155152085@nixpkgs.nixlore.dev>
In-Reply-To: <223117.rc1154953925@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev> <223117.rc1154953925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#discussion_r1155152085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -28,45 +37,27 @@ flutter2.mkFlutterApp rec {
> [...]
> -  postInstall = ''
> -    FAV=$out/app/data/flutter_assets/assets/favicon.png
> +    FAV=$out/share/data/flutter_assets/assets/favicon.png
>      ICO=$out/share/icons
>  
>      install -D $FAV $ICO/fluffychat.png
>      mkdir $out/share/applications
>      cp $desktopItem/share/applications/*.desktop $out/share/applications

I explicitly only mean the mkdir and cp line.
