From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Wed, 04 Oct 2023 18:15:34 +0000
Message-ID: <258328.rc1346281192@nixpkgs.nixlore.dev>
In-Reply-To: <258328.patch.a3a45bea58e9@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.patch.a3a45bea58e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1346281192
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/composable_kernel/default.nix b/pkgs/development/rocm-modules/5/composable_kernel/default.nix
> @@ -15,7 +15,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "composable_kernel";
> -  version = "unstable-2023-01-16";
> +  version = "unstable-2023-09-29";

I think that they have started releasing stable versions for composable_kernel: https://github.com/ROCmSoftwarePlatform/composable_kernel/releases
