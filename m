From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Mon, 25 Sep 2023 22:12:54 +0000
Message-ID: <254813.rc1336435042@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1336435042
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,162 @@
> [...]
> +                    type = str;
> +                    description = "WireGuard public key corresponding to the remote Rosenpass peer.";
> +                  };
> +
> +                  extra_params = mkOption {
> +                    type = listOf str;
> +                    default = [ ];
> +                    description = "Extra WireGuard parameters to set. In NixOS, you would probably not want to set this and configure WireGuard via `config.systemd.network.netdevs`.";

```suggestion
                    description = "Extra WireGuard parameters to set. In NixOS, you would probably not want to set this and configure WireGuard via `systemd.network.netdevs`.";
```
