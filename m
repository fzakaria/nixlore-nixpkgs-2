From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: add ROCm and amdvlk tests
Date: Mon, 14 Nov 2022 11:25:16 +0000
Message-ID: <200757.rc1021381321@nixpkgs.nixlore.dev>
In-Reply-To: <200757@nixpkgs.nixlore.dev>
References: <200757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200757#discussion_r1021381321
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rocm-opencl.nix b/nixos/tests/rocm-opencl.nix
> @@ -0,0 +1,17 @@
> +import ./make-test-hardware.nix ({ lib, pkgs, ... } : {

If we decide to move tests to individual package affected I would rather have a function like `makeImpureTest` that can be imported from nixpkgs and used outside of nixpkgs easier.
