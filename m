From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Sat, 11 Dec 2021 13:27:03 +0000
Message-ID: <140777.rc767154253@nixpkgs.nixlore.dev>
In-Reply-To: <140777.patch.592f58a1900b@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev> <140777.patch.592f58a1900b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r767154253
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -383,6 +399,29 @@ let
>      ff-pbt = callPackage ../development/ocaml-modules/ff/pbt.nix { };
>      ff-sig = callPackage ../development/ocaml-modules/ff/sig.nix { };
>  
> +    ffmpeg = callPackage ../development/ocaml-modules/ffmpeg { };

You could use `callPackages` to make this more compact, see `all-packages.nix` for examples.
