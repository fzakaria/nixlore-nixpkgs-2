From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: 0.252 -> 0.255
Date: Fri, 02 Jun 2023 11:12:11 +0000
Message-ID: <235479.rc1214239620@nixpkgs.nixlore.dev>
In-Reply-To: <235479.rc1214234515@nixpkgs.nixlore.dev>
References: <235479@nixpkgs.nixlore.dev> <235479.rc1214234515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235479#discussion_r1214239620
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -61,7 +60,8 @@ stdenv.mkDerivation rec {
>      "USE_SYSTEM_LIB_FLAC=1"
>      "USE_SYSTEM_LIB_GLM=1"
>      "USE_SYSTEM_LIB_JPEG=1"
> -    "USE_SYSTEM_LIB_LUA=1"
> +    # https://www.mamedev.org/?p=523
> +    # "USE_SYSTEM_LIB_LUA=1"

Upstream recommend to remove the flag instead of setting it to 0.
