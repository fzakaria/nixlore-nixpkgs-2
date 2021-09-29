From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wshowkeys: switch to a working fork
Date: Wed, 29 Sep 2021 22:02:39 +0000
Message-ID: <139777.rc718916124@nixpkgs.nixlore.dev>
In-Reply-To: <139777.patch.5ae3ae8e166b@nixpkgs.nixlore.dev>
References: <139777@nixpkgs.nixlore.dev> <139777.patch.5ae3ae8e166b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139777#discussion_r718916124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wshowkeys/default.nix b/pkgs/tools/wayland/wshowkeys/default.nix
> @@ -1,20 +1,17 @@
> [...]
>  }:
>  
> -let
> -  version = "2020-03-29";
> -  commit = "6388a49e0f431d6d5fcbd152b8ae4fa8e87884ee";
> -in stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {
>    pname = "wshowkeys-unstable";

unstable is part of the version number.
