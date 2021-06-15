From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Tue, 15 Jun 2021 14:39:12 +0000
Message-ID: <125427.rc651859075@nixpkgs.nixlore.dev>
In-Reply-To: <125427.rc651238614@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.rc651238614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r651859075
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1143,6 +1143,8 @@ let
>  
>      reason = callPackage ../development/compilers/reason { };
>  
> +    reason-native = callPackage ../development/ocaml-modules/reason-native { };

What does it solve? It was working before this (at least it seemed).
I have added this anyway.
