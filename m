From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Wed, 20 Jul 2022 15:48:06 +0000
Message-ID: <181328.rc925772787@nixpkgs.nixlore.dev>
In-Reply-To: <181328.patch.4b62b23cd003@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev> <181328.patch.4b62b23cd003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#discussion_r925772787
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -563,6 +563,10 @@ in {
>      inherit (pkgs) antlr4;
>    };
>  
> +  antlr4_9-python3-runtime = callPackage ../development/python-modules/antlr4_9-python3-runtime {

Probably not too important but I feel the general style is something like `antlr4_8-python3-runtime = ...; antlr4_9-python3-runtime = ...; antlr4-python3-runtime = antlr4_9-python3-runtime` (preferably the latest version).
