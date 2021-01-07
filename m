From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: fix build
Date: Thu, 07 Jan 2021 17:27:54 +0000
Message-ID: <108696.rc553473751@nixpkgs.nixlore.dev>
In-Reply-To: <108696.patch.370ffaaca722@nixpkgs.nixlore.dev>
References: <108696@nixpkgs.nixlore.dev> <108696.patch.370ffaaca722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108696#discussion_r553473751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7352,62 +7352,39 @@ in {
> [...]
>      openssl = pkgs.openssl_1_1;
>      inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
>      inherit (pkgs) flatbuffers;
>    };
>  
> -  tensorflow-build = self.tensorflow-build_1;
> -
> -  tensorflow-estimator_1 = callPackage ../development/python-modules/tensorflow-estimator/1 { };

Please add an alias with a throw for tensorflow-estimator_1.
