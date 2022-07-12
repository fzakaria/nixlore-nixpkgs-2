From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam/fhsenv.nix: Add libindicator-gtk2 and libdbusmenu-gtk2
Date: Tue, 12 Jul 2022 12:57:48 +0000
Message-ID: <181023.rc918937610@nixpkgs.nixlore.dev>
In-Reply-To: <181023.patch.b924df32660b@nixpkgs.nixlore.dev>
References: <181023@nixpkgs.nixlore.dev> <181023.patch.b924df32660b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181023#discussion_r918937610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -195,6 +195,8 @@ in buildFHSUserEnv rec {
>      SDL2_ttf
>      SDL2_mixer
>      libappindicator-gtk2
> +    libindicator-gtk2
> +    libdbusmenu-gtk2

```suggestion
    libdbusmenu-gtk2
    libindicator-gtk2
```
