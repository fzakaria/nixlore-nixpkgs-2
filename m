From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan updates
Date: Wed, 27 Oct 2021 20:22:50 +0000
Message-ID: <143042.rc737816743@nixpkgs.nixlore.dev>
In-Reply-To: <143042.rc737813085@nixpkgs.nixlore.dev>
References: <143042@nixpkgs.nixlore.dev> <143042.rc737813085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143042#discussion_r737816743
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -52,21 +52,21 @@ let
> [...]
>    postUnpack = ''
> -    (
> -     cd $sourceRoot/external/git/
> -     cp -a ${letoram-openal-src}/ openal/
> -     chmod --recursive 744 openal/
> -    )
> +    pushd .
> +    cd $sourceRoot/external/git/

Also see https://github.com/NixOS/nixpkgs/pull/143042#discussion_r737816089 and https://github.com/NixOS/nixpkgs/pull/143042#discussion_r737018119
