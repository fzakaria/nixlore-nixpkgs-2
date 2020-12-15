From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geth: initial service
Date: Tue, 15 Dec 2020 23:11:05 +0000
Message-ID: <106983.rc543754586@nixpkgs.nixlore.dev>
In-Reply-To: <106983.patch.3ec9637a059d@nixpkgs.nixlore.dev>
References: <106983@nixpkgs.nixlore.dev> <106983.patch.3ec9637a059d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106983#discussion_r543754586
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -0,0 +1,202 @@
> [...]
> +
> +    options = {
> +
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Enable geth node.";
> +      };

Just noticed I should have used `lib.mkEnableOption` here. Will change that next time I'm on my PC.
