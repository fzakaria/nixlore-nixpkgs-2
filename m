From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Fri, 03 Feb 2023 11:01:14 +0000
Message-ID: <213397.rc1095675804@nixpkgs.nixlore.dev>
In-Reply-To: <213397.patch.ca97b34a972a@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev> <213397.patch.ca97b34a972a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1095675804
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -33,6 +33,7 @@ let
>        coq-bits = callPackage ../development/coq-modules/coq-bits {};
>        coq-elpi = callPackage ../development/coq-modules/coq-elpi {};
>        coq-ext-lib = callPackage ../development/coq-modules/coq-ext-lib {};
> +      coq-lsp = callPackage ../development/coq-modules/coq-lsp {};
>        coq-haskell = callPackage ../development/coq-modules/coq-haskell { };

Can we try to keep this list in alphabetical order?
