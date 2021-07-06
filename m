From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 06 Jul 2021 14:40:42 +0000
Message-ID: <129432.rc664618847@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r664618847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/dcap/default.nix b/pkgs/os-specific/linux/intel-sgx/dcap/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
> +
> +  installPhase = ''
> +    install -D intel_sgx.ko $out/lib/modules/${kernel.modDirVersion}/drivers/intel/sgx/intel_sgx.ko
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/intel/SGXDataCenterAttestationPrimitives";

Missing maintainer.
