From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 10:27:16 +0000
Message-ID: <126569.rc651658841@nixpkgs.nixlore.dev>
In-Reply-To: <126569.rc651382962@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.rc651382962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651658841
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4344,6 +4344,10 @@ in {
>  
>    mlxtend = callPackage ../development/python-modules/mlxtend { };
>  
> +  mlt-bindings = callPackage ../development/python-modules/mlt-bindings {
> +    mlt = (callPackage ../development/libraries/mlt { python = self.python; enablePython = true; });

I've refactored the Python3 MLT bindings thanks to the answer of jtojnar here:

https://discourse.nixos.org/t/libxml-not-found-with-dependent-build/13603/5

The `development/python-modules/mlt-bindings` package definiton was removed altogether.
