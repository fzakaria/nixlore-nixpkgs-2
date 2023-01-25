From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Wed, 25 Jan 2023 17:32:08 +0000
Message-ID: <212600.rc1086944747@nixpkgs.nixlore.dev>
In-Reply-To: <212600.rc1086934971@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev> <212600.rc1086934971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1086944747
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -1,36 +1,44 @@
> [...]
> +, enableXWayland ? true
>  , conf ? null
>  , patches ? [ ]
>  }:
>  
>  let
>    totalPatches = patches ++ [ ];
> +  wlroots = wlroots_0_16;

Reference: https://github.com/NixOS/nixpkgs/issues/204303
