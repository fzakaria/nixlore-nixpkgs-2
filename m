From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexttrace: init at 1.1.3
Date: Tue, 07 Mar 2023 20:17:21 +0000
Message-ID: <218771.rc1128535994@nixpkgs.nixlore.dev>
In-Reply-To: <218771.patch.5e651fe37e98@nixpkgs.nixlore.dev>
References: <218771@nixpkgs.nixlore.dev> <218771.patch.5e651fe37e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218771#discussion_r1128535994
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nexttrace.nix b/nixos/modules/programs/nexttrace.nix
> @@ -0,0 +1,42 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Whether to add nexttrace to the global environment and configure a
> +          setcap wrapper for it.
> +        '';
> +      };

```suggestion
      enable = mkEnableOption (lib.mdDoc "Nexttrace to the global environment and configure a setcap wrapper for it");
```
