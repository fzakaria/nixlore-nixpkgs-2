From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.jaraco_collections: 3.8.0 -> 4.3.0
Date: Sun, 02 Jul 2023 08:59:05 +0000
Message-ID: <240861.rc1249369192@nixpkgs.nixlore.dev>
In-Reply-To: <240861.rc1249362324@nixpkgs.nixlore.dev>
References: <240861@nixpkgs.nixlore.dev> <240861.rc1249362324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240861#discussion_r1249369192
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco_collections/default.nix b/pkgs/development/python-modules/jaraco_collections/default.nix
> @@ -22,9 +23,12 @@ buildPythonPackage rec {
>    '';
>  
>    nativeBuildInputs = [
> +    setuptools
>      setuptools-scm
>    ];
>  
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

Good catch, will be fixed by https://github.com/NixOS/nixpkgs/pull/241067.
