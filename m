From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Thu, 11 Nov 2021 08:43:40 +0000
Message-ID: <129432.rc747305282@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r747305282
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20603,6 +20603,9 @@ in
>  
>    intel-ocl = callPackage ../os-specific/linux/intel-ocl { };
>  
> +  intel-sgx-sdk = callPackage (import ../os-specific/linux/intel-sgx { type = "sdk"; }) { };

With #126990 in the tree, I think this PR now needs to be rebased.
