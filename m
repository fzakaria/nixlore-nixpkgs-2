From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rigsofrods: 0.4.7.0 -> 2021.04
Date: Thu, 12 Aug 2021 09:44:12 +0000
Message-ID: <131564.rc687557516@nixpkgs.nixlore.dev>
In-Reply-To: <131564.patch.0bdece261366@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev> <131564.patch.0bdece261366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564#discussion_r687557516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
> @@ -34,12 +54,13 @@ stdenv.mkDerivation rec {
>       libXxf86vm libICE
>       libXrender
>       SDL2
> +     pugixml
>     ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit;
>  
>    meta = {

```suggestion
  meta = with lib; {
```
