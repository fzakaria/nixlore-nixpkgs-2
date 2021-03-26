From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Fri, 26 Mar 2021 12:25:59 +0000
Message-ID: <116578.rc602240698@nixpkgs.nixlore.dev>
In-Reply-To: <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.patch.badbbb7e056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r602240698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +        See <link
> +        xlink:href="https://github.com/node-red/node-red/blob/master/packages/node_modules/node-red/settings.js"/>
> +        for a configuration example.
> +      '';
> +    };
> +
> +    port = mkOption {
> +      type = types.int;

```suggestion
      type = types.port;
```
