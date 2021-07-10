From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Sat, 10 Jul 2021 08:11:52 +0000
Message-ID: <129432.rc667308748@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r667308748
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,296 @@
> +{ type, debug ? false }:
> +assert builtins.elem type [ "sdk" "psw" ];

```suggestion
# SDK: Software development kit for developing enclave applications
# PSW: Platform software to run the enclaves
assert builtins.elem type [ "sdk" "psw" ];
```
