From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: random improvements
Date: Sun, 03 Apr 2022 21:42:08 +0000
Message-ID: <167058.rc841281239@nixpkgs.nixlore.dev>
In-Reply-To: <167058.rc841259109@nixpkgs.nixlore.dev>
References: <167058@nixpkgs.nixlore.dev> <167058.rc841259109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167058#discussion_r841281239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6374,6 +6374,10 @@ in {
>  
>    plexwebsocket = callPackage ../development/python-modules/plexwebsocket { };
>  
> +  plfit = toPythonModule (pkgs.plfit.override {

> Just to clarify, what igraph depends on is this package: https://github.com/ntamas/plfit

That's the one I packaged.
But there's a Python package of the same name, which could lead to confusion.
