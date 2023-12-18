From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Mon, 18 Dec 2023 13:30:19 +0000
Message-ID: <254845.rc1430146593@nixpkgs.nixlore.dev>
In-Reply-To: <254845.patch.8d2a5753fd6d@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev> <254845.patch.8d2a5753fd6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#discussion_r1430146593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
> @@ -1,36 +1,30 @@
> [...]
>    };
>  
> -  # Fix typo: https://github.com/intel/ipp-crypto/pull/33
> -  postPatch = ''
> -    substituteInPlace sources/cmake/ippcp-gen-config.cmake \
> -      --replace 'ippcpo-config.cmake' 'ippcp-config.cmake'
> -  '';
> +  enableParallelBuilding = true;

Same here
