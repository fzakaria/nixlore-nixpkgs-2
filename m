From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Wed, 21 Jul 2021 04:34:26 +0000
Message-ID: <126990.rc673653619@nixpkgs.nixlore.dev>
In-Reply-To: <126990.rc673367761@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.rc673367761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r673653619
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  ocamlPackages,
> +  openssl,
> +  perl,
> +  python3,
> +  texinfo
> +}:
> +
> +stdenvNoCC.mkDerivation {

Good question. Before starting to work on this I had no prior experience with `nix`, and my starting point was the work of Intel's linux-sgx project at https://github.com/intel/linux-sgx/blob/master/linux/reproducibility/Dockerfile#L21.

I tried to use _just_ `stdenv` but it was somehow failing. I'll give it another try.
