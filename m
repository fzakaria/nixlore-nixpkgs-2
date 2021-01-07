From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: fix build
Date: Thu, 07 Jan 2021 17:27:41 +0000
Message-ID: <108696.rc553473632@nixpkgs.nixlore.dev>
In-Reply-To: <108696.patch.370ffaaca722@nixpkgs.nixlore.dev>
References: <108696@nixpkgs.nixlore.dev> <108696.patch.370ffaaca722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108696#discussion_r553473632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7352,62 +7352,39 @@ in {
> [...]
> +  tensorflow-estimator_2 = callPackage ../development/python-modules/tensorflow-estimator { };
>  
>    tensorflow-estimator = self.tensorflow-estimator_1;
>  
>    tensorflow-probability = callPackage ../development/python-modules/tensorflow-probability { };
>  
> -  tensorflow = self.tensorflow_1;
> -  tensorflow_1 = self.tensorflow-build_1;

Please add an alias with a throw for tensorflow_1.
