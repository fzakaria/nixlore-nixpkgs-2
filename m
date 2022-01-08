From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sat, 08 Jan 2022 22:46:36 +0000
Message-ID: <154051.rc780714535@nixpkgs.nixlore.dev>
In-Reply-To: <154051.patch.f4ef264724d8@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.patch.f4ef264724d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780714535
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
> @@ -23,34 +23,44 @@ in mkDerivation rec {
> [...]
> -    homepage = "https://multimc.org/";
> +    homepage = "https://polymc.org/";
>      description = "A free, open source launcher for Minecraft";
>      longDescription = ''
>        Allows you to have multiple, separate instances of Minecraft (each with their own mods, texture packs, saves, etc) and helps you manage them and their associated options with a simple interface.
>      '';
>      platforms = platforms.linux;
>      license = licenses.asl20;

```suggestion
    license = licenses.gpl3Plus;
```
Per upstream.
