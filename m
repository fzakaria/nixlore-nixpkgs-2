From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Sat, 04 Dec 2021 14:34:58 +0000
Message-ID: <148593.rc762432390@nixpkgs.nixlore.dev>
In-Reply-To: <148593.patch.0b5c9f81e26e@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev> <148593.patch.0b5c9f81e26e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#discussion_r762432390
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -0,0 +1,245 @@
> [...]
> +      description = "AESM configuration";
> +      default = { };
> +      type = types.submodule {
> +        options.whitelistUrl = mkOption {
> +          type = with types; nullOr str;
> +          default = null;
> +          example = "http://whitelist.trustedservices.intel.com/SGX/LCWL/Linux/sgx_white_list_cert.bin";
> +          description = "URL to retrive authorized Intel SGX enclave signers.";

```suggestion
          description = "URL to retrieve authorized Intel SGX enclave signers.";
```
