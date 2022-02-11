From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Fri, 11 Feb 2022 11:41:43 +0000
Message-ID: <136166.rc804574380@nixpkgs.nixlore.dev>
In-Reply-To: <136166.rc804499753@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev> <136166.rc804499753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#discussion_r804574380
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -69,7 +64,7 @@ let
>  
>    self = stdenv.mkDerivation rec {
>      pname = "pipewire";
> -    version = "0.3.45";
> +    version = "0.3.43";

@SuperSandro2000 fixed, 0.3.45 seems to spit an error saying that it cannot find `x11-xcb`, though.
