From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 15:17:17 +0000
Message-ID: <192548.rc990201233@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990201233
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -23,27 +24,28 @@ let
> [...]
>      "atlasrep"
> -    "autpgrp-*"
> -    "alnuth-*"
> -    "crisp-*"
> -    "ctbllib-*"
> -    "FactInt-*"
> +    "autpgrp"
> +    "alnuth"

I am not sure if this is relevant, but: to be actually useful, `alnuth` needs `pari-gp`. But it only needs a path to the `gp` executable.

To be clear, this does not affect functionality of basic GAP, just when someone starts to interact with this particular part of it...

I am not sure what conclusion to draw from this; perhaps none; I just wanted to make sure you are aware (perhaps you already are)
