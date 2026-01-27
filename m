From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 27 Jan 2026 14:35:26 +0000
Message-ID: <225601.rc2732324019@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2732324019
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,565 @@
> [...]
> -        default = "I2Pd";
> +      # Server/generic tunnels
> +      serverTunnels = mkOption {
>          description = ''
> -          Name i2pd appears in UPnP forwardings list.
> +          Free-form "server" tunnels. Options are passed to `tunnels.conf`.
> +          Mnemonic: we serving some service to others.
> +          See `https://i2pd.readthedocs.io/en/latest/user-guide/tunnels/#servergeneric-tunnels`

```suggestion
          See <https://i2pd.readthedocs.io/en/latest/user-guide/tunnels/#servergeneric-tunnels>
```
