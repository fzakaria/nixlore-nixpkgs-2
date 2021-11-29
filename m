From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.*: apply nixpkgs-fmt
Date: Mon, 29 Nov 2021 16:07:28 +0000
Message-ID: <147844.rc758511074@nixpkgs.nixlore.dev>
In-Reply-To: <147844@nixpkgs.nixlore.dev>
References: <147844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147844#discussion_r758511074
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
> @@ -39,9 +39,9 @@ stdenv.mkDerivation rec {
>    version = "5.2.0";
>  
>    /* csd-power-manager.c:50:10: fatal error: csd-power-proxy.h: No such file or directory
> -   #include "csd-power-proxy.h"
> -            ^~~~~~~~~~~~~~~~~~~
> -  compilation terminated. */
> +    #include "csd-power-proxy.h"
> +    ^~~~~~~~~~~~~~~~~~~

that doesn't look right
