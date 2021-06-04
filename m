From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ansiterminal: 0.7 -> 0.8.2
Date: Fri, 04 Jun 2021 04:45:13 +0000
Message-ID: <125503.rc645285345@nixpkgs.nixlore.dev>
In-Reply-To: <125503.patch.c87ca392a6c1@nixpkgs.nixlore.dev>
References: <125503@nixpkgs.nixlore.dev> <125503.patch.c87ca392a6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125503#discussion_r645285345
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ansiterminal/default.nix b/pkgs/development/ocaml-modules/ansiterminal/default.nix
> @@ -1,34 +1,28 @@
> [...]
>      longDescription = ''
>        ANSITerminal is a module allowing to use the colors and cursor
>        movements on ANSI terminals. It also works on the windows shell (but
>        this part is currently work in progress).
>      '';
> +    inherit (src.meta) homepage;
>      license = licenses.lgpl3;
>      platforms = ocaml.meta.platforms or [];

The `platforms` information is automatically set by `buildDunePackage`.
