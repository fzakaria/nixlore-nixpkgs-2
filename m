From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komga: add module
Date: Sun, 14 Aug 2022 02:35:03 +0000
Message-ID: <186356.rc945219549@nixpkgs.nixlore.dev>
In-Reply-To: <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
References: <186356@nixpkgs.nixlore.dev> <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186356#discussion_r945219549
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
> @@ -0,0 +1,100 @@
> [...]
> +        '';
> +      };
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to open the firewall for the port in <option>services.komga.port</option>.

```suggestion
        description = lib.mdDoc ''
          Whether to open the firewall for the port in {option}`services.komga.port`.
```
