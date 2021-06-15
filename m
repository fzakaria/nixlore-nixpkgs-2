From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Tue, 15 Jun 2021 01:32:09 +0000
Message-ID: <126569.rc651382962@nixpkgs.nixlore.dev>
In-Reply-To: <126569.patch.59b66edba7e5@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.patch.59b66edba7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r651382962
X-GitHub-Login: SuperSandro2000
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

Should we move this to top-level.nix?
