From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add coqPackages.mathcomp-apery
Date: Wed, 29 Mar 2023 20:51:23 +0000
Message-ID: <223753.rc1152471952@nixpkgs.nixlore.dev>
In-Reply-To: <223753.patch.87d69cfe8bfe@nixpkgs.nixlore.dev>
References: <223753@nixpkgs.nixlore.dev> <223753.patch.87d69cfe8bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223753#discussion_r1152471952
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -85,6 +85,7 @@ let
>        mathcomp-zify = callPackage ../development/coq-modules/mathcomp-zify {};
>        mathcomp-algebra-tactics = callPackage ../development/coq-modules/mathcomp-algebra-tactics {};
>        mathcomp-tarjan = callPackage ../development/coq-modules/mathcomp-tarjan {};
> +      mathcomp-apery = callPackage ../development/coq-modules/mathcomp-apery {};

Isn’t this list supposed to be in alphabetical order?
