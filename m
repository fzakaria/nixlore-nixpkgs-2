From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-gamesdk: install header file
Date: Tue, 05 Sep 2023 18:39:29 +0000
Message-ID: <232962.rc1316264212@nixpkgs.nixlore.dev>
In-Reply-To: <232962.rc1314723711@nixpkgs.nixlore.dev>
References: <232962@nixpkgs.nixlore.dev> <232962.rc1314723711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232962#discussion_r1316264212
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
> @@ -27,6 +29,8 @@ stdenv.mkDerivation rec {
>        runHook preInstall
>  
>        install -Dm555 lib/${processor}/discord_game_sdk${sharedLibrary} $out/lib/discord_game_sdk${sharedLibrary}
> +

Fixed
