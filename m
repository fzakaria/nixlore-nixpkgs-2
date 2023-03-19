From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: re-establish alphabetical order at top-level
Date: Sun, 19 Mar 2023 21:42:38 +0000
Message-ID: <222055.rc1141476133@nixpkgs.nixlore.dev>
In-Reply-To: <222055.patch.045cf7df320d@nixpkgs.nixlore.dev>
References: <222055@nixpkgs.nixlore.dev> <222055.patch.045cf7df320d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222055#discussion_r1141476133
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -567,14 +626,26 @@ let
>  
>      hmap = callPackage ../development/ocaml-modules/hmap { };
>  
> +    hol_light = callPackage ../applications/science/logic/hol_light { }; # App from all-packages

I’d rather see this out of this set. Currently, the few packages that should be kicked out of here are conveniently gathered at the end. With this change, they get lost.
