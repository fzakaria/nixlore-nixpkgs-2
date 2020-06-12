From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 1.11.0
Date: Fri, 12 Jun 2020 11:08:57 +0000
Message-ID: <90158.rc439356265@nixpkgs.nixlore.dev>
In-Reply-To: <90158.rc439255546@nixpkgs.nixlore.dev>
References: <90158@nixpkgs.nixlore.dev> <90158.rc439255546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90158#discussion_r439356265
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
> @@ -94,7 +96,7 @@ let
>      # mathcomp preferred versions by decreasing order
>      # (the first version in the list will be tried first)
>      version-preferences =
> -      [ "1.10.0" "1.9.0" "1.11.0+beta1" "1.8.0" "1.7.0" "1.6.1" ];
> +      [ "1.10.0" "1.11.0" "1.9.0" "1.11+beta1" "1.8.0" "1.7.0" "1.6.1" ];

I think I should remove it indeed.
