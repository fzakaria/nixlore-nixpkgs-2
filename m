From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Mon, 23 Aug 2021 09:07:20 +0000
Message-ID: <135182.rc693795355@nixpkgs.nixlore.dev>
In-Reply-To: <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r693795355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/distccd.nix b/nixos/modules/services/development/distccd.nix
> @@ -0,0 +1,144 @@
> [...]
> +        default = pkgs.distcc;
> +        description = ''
> +          The distcc package to use.
> +        '';
> +      };
> +
> +      port = mkOption {
> +        type = types.int;

```suggestion
        type = types.port;
```
