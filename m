From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 10:22:43 +0000
Message-ID: <139755.rc719268880@nixpkgs.nixlore.dev>
In-Reply-To: <139755.rc719083767@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.rc719083767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719268880
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -607,6 +607,8 @@ let
>  
>      lambdaTerm = callPackage ../development/ocaml-modules/lambda-term { };
>  
> +    ledit = callPackage ../development/ocaml-modules/ledit { };

Okay, I wasn't sure how packages were split between ocamlPackages, all-packages, etc...
Thanks for the clarifications
I moved ledit to all-packages.nix
