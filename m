From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sun, 20 Mar 2022 16:28:53 +0000
Message-ID: <164016.rc830640931@nixpkgs.nixlore.dev>
In-Reply-To: <164016.patch.397b8257a0f9@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.patch.397b8257a0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830640931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -0,0 +1,158 @@
> [...]
> +    };
> +
> +    systemd.additionalUpstreamUserUnits = mkOption {
> +      default = [];
> +      type = types.listOf types.str;
> +      example = [];
> +      description = ''
> +        Additional units shipped with systemd that shall be enabled for per-user systemd instances.

```suggestion
        Additional units shipped with systemd that should be enabled for per-user systemd instances.
```

I think should is more fitting, since you're not proposing anything here. Also seen in a few other places.
