From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: 0.10.0 -> 0.11.0
Date: Fri, 05 Nov 2021 14:57:17 +0000
Message-ID: <143173.rc743734806@nixpkgs.nixlore.dev>
In-Reply-To: <143173.rc737772184@nixpkgs.nixlore.dev>
References: <143173@nixpkgs.nixlore.dev> <143173.rc737772184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143173#discussion_r743734806
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
> @@ -70,5 +77,6 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ xiorcale ] ++ teams.pantheon.members;
>      platforms = platforms.linux;
>      license = licenses.gpl3;
> +    mainProgram = "com.github.stsdc.monitor";

weird in the same way nix store paths are weird.

it solves a problem. you can install multiple applications with the same name, like Code

maybe there are more reasons. i haven't actually looked into it

https://medium.com/elementaryos/cleaning-up-app-codenames-ef9fc637ddef

>This is encouraged by FreeDesktop.Org projects like D-BUS as well as by GNOME
