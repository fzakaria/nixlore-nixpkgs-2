From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] go-ethereum service: Added option to enable IPC
Date: Wed, 26 Apr 2023 09:56:29 +0000
Message-ID: <202679.rc1177640773@nixpkgs.nixlore.dev>
In-Reply-To: <202679@nixpkgs.nixlore.dev>
References: <202679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202679#discussion_r1177640773
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -17,6 +17,15 @@ let
>          description = lib.mdDoc "Port number Go Ethereum will be listening on, both TCP and UDP.";
>        };
>  
> +      ipc = {
> +        enable = lib.mkEnableOption (lib.mdDoc "Enables the IPC-RCP server");
> +        path = mkOption {
> +          type = types.str;
> +          default = "geth.icp";

```suggestion
          default = "geth.ipc";
```
