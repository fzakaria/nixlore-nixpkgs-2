From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Thu, 09 Mar 2023 21:37:47 +0000
Message-ID: <218166.rc1131637460@nixpkgs.nixlore.dev>
In-Reply-To: <218166.rc1131553846@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.rc1131553846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1131637460
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +  symlinkJoin,
> +  which,
> +  pythonPackages,
> +  pythonSupport ? false,
> +}:
> +assert lib.asserts.assertMsg
> +(pythonPackages.torch.cudaSupport)
> +"tiny-cuda-nn requires torch to be built with cudaSupport"; let

Sorry, that was part Alejandra and part me forgetting to run the formatter again.
