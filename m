From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arcan updates
Date: Tue, 26 Oct 2021 19:59:56 +0000
Message-ID: <143042.rc736875021@nixpkgs.nixlore.dev>
In-Reply-To: <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
References: <143042@nixpkgs.nixlore.dev> <143042.patch.65e85478f3c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143042#discussion_r736875021
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -52,21 +52,19 @@ let
> [...]
> +    rev = "e0182b944152fbcb49f5c16932d38c05a9fb2680";
> +    hash = "sha256-4FodFuO51ehvyjH4YaF/xBY9dwA6cP/e6/BvEsH4w7U=";
>    };
>  
>    postUnpack = ''
> -    (
> -     cd $sourceRoot/external/git/
> +    (cd $sourceRoot/external/git/

maybe pushd can be better?
