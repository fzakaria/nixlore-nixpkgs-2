From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Wed, 06 Oct 2021 18:50:44 +0000
Message-ID: <140777.rc723587468@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r723587468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camomile/default.nix b/pkgs/development/ocaml-modules/camomile/default.nix
> @@ -21,10 +21,15 @@ buildDunePackage rec {
> [...]
>    meta = {
>      inherit (src.meta) homepage;
>      maintainers = [ lib.maintainers.vbgl ];
>      license = lib.licenses.lgpl21;
>      description = "A Unicode library for OCaml";
>    };
>  }
> +

One new line to much.
