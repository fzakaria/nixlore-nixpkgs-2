From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Mon, 12 Sep 2022 21:34:31 +0000
Message-ID: <189176.rc968953489@nixpkgs.nixlore.dev>
In-Reply-To: <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r968953489
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -118,23 +118,52 @@ let
> [...]
> +          differently.
> +        '';
> +      };
> +
> +      mtu = mkOption {
> +        default = null;
> +        type = with types; nullOr int;
> +        example = "1280";

```suggestion
        example = 1280;
```

Should be an int.
