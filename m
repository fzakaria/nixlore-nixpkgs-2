From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbclPackages.gsll: mark as broken
Date: Wed, 09 Nov 2022 22:08:37 +0000
Message-ID: <200285.rc1018460762@nixpkgs.nixlore.dev>
In-Reply-To: <200285.rc1018257791@nixpkgs.nixlore.dev>
References: <200285@nixpkgs.nixlore.dev> <200285.rc1018257791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200285#discussion_r1018460762
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
> @@ -35997,6 +35997,7 @@ in {
>      });
>      systems = [ "gsll" ];
>      lispLibs = [ (getAttr "alexandria" pkgs) (getAttr "foreign-array" pkgs) (getAttr "cffi-grovel" pkgs) (getAttr "cffi-libffi" pkgs) (getAttr "lisp-unit" pkgs) (getAttr "metabang-bind" pkgs) (getAttr "trivial-features" pkgs) (getAttr "trivial-garbage" pkgs) ];
> +    nativeLibs = [ nativePkgs.gsl nativePkgs.pkg-config ];

marking it back as broken but with updated comment. Not sure how to make it build atm
