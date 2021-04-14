From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages update
Date: Wed, 14 Apr 2021 06:35:17 +0000
Message-ID: <118134.rc612973300@nixpkgs.nixlore.dev>
In-Reply-To: <118134.patch.52d06e936115@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev> <118134.patch.52d06e936115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134#discussion_r612973300
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -23,6 +23,7 @@ let
>        coq-bits = callPackage ../development/coq-modules/coq-bits {};
>        coq-elpi = callPackage ../development/coq-modules/coq-elpi {};
>        coq-ext-lib = callPackage ../development/coq-modules/coq-ext-lib {};
> +      coq-itree = callPackage ../development/coq-modules/coq-itree { };

Please use the name of the library (what you’ll write between `From` and `Require`) for the attribute and directory.
