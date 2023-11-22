From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 22 Nov 2023 18:03:27 +0000
Message-ID: <259068.rc1402490658@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357277736@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357277736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1402490658
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

As on Matrix in the CUDA maintainers space, we don't want to include the CUDA Toolkit runfile installer for a number of reasons. Let's see what can be done to get around this build system nonsense :)
