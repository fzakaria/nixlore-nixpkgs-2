From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Sun, 21 Feb 2021 22:05:46 +0000
Message-ID: <106983.rc579873089@nixpkgs.nixlore.dev>
In-Reply-To: <106983.rc579584021@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev> <106983.rc579584021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#discussion_r579873089
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -0,0 +1,198 @@
> [...]
> +        description = ''
> +          Additional arguments passed to Go Ethereum.
> +        '';
> +        default = "";
> +      };
> +
> +      package = mkOption {
> +        default = pkgs.go-ethereum;

Per @adisbladis comment it makes sense to keep both service and package as is. As the geth service is just one think provided by the go-ethereum package.
