From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 06 Jul 2021 14:40:11 +0000
Message-ID: <129432.rc664618340@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r664618340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/sgx1/default.nix b/pkgs/os-specific/linux/intel-sgx/sgx1/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -D isgx.ko $out/lib/modules/${kernel.modDirVersion}/drivers/intel/sgx/isgx.ko
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://01.org/intel-softwareguard-extensions";
> +    license = licenses.bsd3;
> +    description = "Intel SGX Linux Driver";
> +    platforms = platforms.linux;

Missing maintainer.
