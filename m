From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: fix build
Date: Thu, 07 Jan 2021 17:28:06 +0000
Message-ID: <108696.rc553473879@nixpkgs.nixlore.dev>
In-Reply-To: <108696.patch.370ffaaca722@nixpkgs.nixlore.dev>
References: <108696@nixpkgs.nixlore.dev> <108696.patch.370ffaaca722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108696#discussion_r553473879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7352,62 +7352,39 @@ in {
> [...]
> -    inherit (pkgs.linuxPackages) nvidia_x11;
> -    cudatoolkit = pkgs.cudatoolkit_10;
> -    cudnn = pkgs.cudnn_cudatoolkit_10;
> -  };
> -
> -  tensorflow-bin = self.tensorflow-bin_1;
> -
> -  tensorflow-build_1 = callPackage ../development/python-modules/tensorflow/1 {

Please add an alias with a throw for tensorflow-build_1.
