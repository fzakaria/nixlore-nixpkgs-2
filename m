From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.six: run tests
Date: Fri, 09 Dec 2022 20:06:09 +0000
Message-ID: <205356.rc1044807160@nixpkgs.nixlore.dev>
In-Reply-To: <205356.patch.ebff526067e1@nixpkgs.nixlore.dev>
References: <205356@nixpkgs.nixlore.dev> <205356.patch.ebff526067e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205356#discussion_r1044807160
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
> @@ -79,6 +79,10 @@ with self; with super; {
>  
>    setuptools-scm = callPackage ../development/python2-modules/setuptools-scm { };
>  
> +  six = super.six.overridePythonAttrs (_: {
> +    doCheck = false;  # curcular dependency

`curcular dependency` => `circular dependency with pytest`
