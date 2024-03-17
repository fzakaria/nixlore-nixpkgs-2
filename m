From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: init
Date: Sun, 17 Mar 2024 21:30:36 +0000
Message-ID: <259092.rc1527618243@nixpkgs.nixlore.dev>
In-Reply-To: <259092.rc1527588583@nixpkgs.nixlore.dev>
References: <259092@nixpkgs.nixlore.dev> <259092.rc1527588583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259092#discussion_r1527618243
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
> @@ -0,0 +1,181 @@
> [...]
> +  };
> +
> +  config = mkIf (cfg.enable && cfg.useNetworkd) {
> +
> +    # TODO: Some of these options may be possible to support in networkd.
> +    #
> +    # privateKey and presharedKey are trivial to support, but we deliberately
> +    # don't to discourage putting secrets in the /nix store.

I don't think that would be grammatically correct, but I rephrased it to address the confusion:

> privateKey and presharedKey are trivial to support, but we deliberately don't **in order to** discourage putting secrets in the /nix store.
