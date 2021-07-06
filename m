From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 06 Jul 2021 14:38:06 +0000
Message-ID: <129432.rc664616342@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r664616342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +      mkdir -p $out/include
> +      cp -r common/inc/* $out/include/
> +      cp psw/enclave_common/sgx_enclave_common.h $out/include/
> +
> +      cp external/ippcp_internal/inc/ippcp.h $out/include/
> +      cp external/ippcp_internal/inc/ippcpdefs.h $out/include/
> +      cp external/ippcp_internal/inc/ippversion.h $out/include/
> +      cp external/ippcp_internal/inc/sgx_ippcp.h $out/include/

```suggestion
      cp external/ippcp_internal/inc/*.h $out/include/
```
Can we do this?
