From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: random improvements
Date: Sun, 03 Apr 2022 18:18:30 +0000
Message-ID: <167058.rc841259109@nixpkgs.nixlore.dev>
In-Reply-To: <167058.patch.44c7b858fce6@nixpkgs.nixlore.dev>
References: <167058@nixpkgs.nixlore.dev> <167058.patch.44c7b858fce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167058#discussion_r841259109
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

I'm not sure this is the correct name cause plfit is a different package on PyPI: https://pypi.org/project/plfit/
