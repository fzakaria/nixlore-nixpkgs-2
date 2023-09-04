From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-gamesdk: install header file
Date: Mon, 04 Sep 2023 10:05:48 +0000
Message-ID: <232962.rc1314723711@nixpkgs.nixlore.dev>
In-Reply-To: <232962.patch.a63ad8fca6d6@nixpkgs.nixlore.dev>
References: <232962@nixpkgs.nixlore.dev> <232962.patch.a63ad8fca6d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232962#discussion_r1314723711
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
> @@ -27,6 +29,8 @@ stdenv.mkDerivation rec {
>        runHook preInstall
>  
>        install -Dm555 lib/${processor}/discord_game_sdk${sharedLibrary} $out/lib/discord_game_sdk${sharedLibrary}
> +

There are extra spaces on this line so the check fails
