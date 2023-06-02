From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: use upstream icon for darwin
Date: Fri, 02 Jun 2023 04:17:12 +0000
Message-ID: <235435.rc1213898191@nixpkgs.nixlore.dev>
In-Reply-To: <235435.rc1213698551@nixpkgs.nixlore.dev>
References: <235435@nixpkgs.nixlore.dev> <235435.rc1213698551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235435#discussion_r1213898191
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -123,6 +123,10 @@ stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
>      mimeTypes = [ "x-scheme-handler/element" ];
>    };
>  
> +  postFixup = lib.optional stdenv.isDarwin ''

This doesn't seem to have a functional difference, but applied anyway.
