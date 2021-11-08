From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwm: 1685 -> 2.4.0
Date: Mon, 08 Nov 2021 19:55:42 +0000
Message-ID: <145024.rc745047656@nixpkgs.nixlore.dev>
In-Reply-To: <145024.patch.4595cfb6229f@nixpkgs.nixlore.dev>
References: <145024@nixpkgs.nixlore.dev> <145024.patch.4595cfb6229f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145024#discussion_r745047656
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
> @@ -38,12 +36,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  preConfigure = "./autogen.sh";
> -
>    meta = {
>      homepage = "http://joewing.net/projects/jwm/";
>      description = "Joe's Window Manager is a light-weight X11 window manager";
> -    license = lib.licenses.gpl2;
> +    license = lib.licenses.gpl2Plus;

Seems to be using MIT license instead :thinking: .

https://github.com/joewing/jwm/blob/v2.4.0/LICENSE
