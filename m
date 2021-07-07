From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 18:29:15 +0000
Message-ID: <129432.rc665613182@nixpkgs.nixlore.dev>
In-Reply-To: <129432.rc665605390@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.rc665605390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r665613182
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/sgx1/default.nix b/pkgs/os-specific/linux/intel-sgx/sgx1/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "intel-sgx-sgx1";
> +  version = "master";
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "linux-sgx-driver";
> +    rev = "0373e2e8b96d9a261657b7657cb514f003f67094";

I wasn't aware that there was already a driver, good catch! I'll see if the existing one works with my system.
