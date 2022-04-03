From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Sun, 03 Apr 2022 14:35:00 +0000
Message-ID: <162385.rc841231787@nixpkgs.nixlore.dev>
In-Reply-To: <162385.r929681930@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.r929681930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r841231787
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -736,8 +736,6 @@ let
>  
>      metrics-lwt = callPackage ../development/ocaml-modules/metrics/lwt.nix { };
>  
> -    metrics-mirage = callPackage ../development/ocaml-modules/metrics/mirage.nix { };

why are you removing this?
