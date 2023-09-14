From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 14 Sep 2023 14:19:22 +0000
Message-ID: <249259.rc1326028543@nixpkgs.nixlore.dev>
In-Reply-To: <249259.rc1325140855@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.rc1325140855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1326028543
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -335,7 +367,6 @@ in buildPythonPackage rec {
>  
>    checkPhase = with lib.versions; with lib.strings; concatStringsSep " " [
>      "runHook preCheck"
> -    cudaStubEnv

Setting `doCheck = true;`, it still works 🤷‍♂️

Should it not?
