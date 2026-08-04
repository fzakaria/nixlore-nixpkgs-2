From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 04 Aug 2026 20:23:07 +0000
Message-ID: <225601.rc3715904606@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3715904606
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> -        type = types.int;
> -        default = 0;
> +      # Server/generic tunnels
> +      serverTunnels = lib.mkOption {
>          description = ''
> -          Maximum number of open files (0 - use system default).
> +          Free-form "server" tunnels. Options are passed to `tunnels.conf`.
> +          Mnemonic: we serving some service to others.

```suggestion
          Mnemonic: we serve a service to others.
```
