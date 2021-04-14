From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages update
Date: Wed, 14 Apr 2021 07:59:32 +0000
Message-ID: <118134.rc613024101@nixpkgs.nixlore.dev>
In-Reply-To: <118134.rc612973300@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev> <118134.rc612973300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134#discussion_r613024101
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -23,6 +23,7 @@ let
>        coq-bits = callPackage ../development/coq-modules/coq-bits {};
>        coq-elpi = callPackage ../development/coq-modules/coq-elpi {};
>        coq-ext-lib = callPackage ../development/coq-modules/coq-ext-lib {};
> +      coq-itree = callPackage ../development/coq-modules/coq-itree { };

Thanks for the review!   I've pushed new patches.
