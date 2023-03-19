From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: re-establish alphabetical order at top-level
Date: Sun, 19 Mar 2023 21:52:56 +0000
Message-ID: <222055.rc1141477808@nixpkgs.nixlore.dev>
In-Reply-To: <222055.rc1141476133@nixpkgs.nixlore.dev>
References: <222055@nixpkgs.nixlore.dev> <222055.rc1141476133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222055#discussion_r1141477808
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -567,14 +626,26 @@ let
>  
>      hmap = callPackage ../development/ocaml-modules/hmap { };
>  
> +    hol_light = callPackage ../applications/science/logic/hol_light { }; # App from all-packages

Done
