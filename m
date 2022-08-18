From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Thu, 18 Aug 2022 07:47:31 +0000
Message-ID: <184973.rc948764946@nixpkgs.nixlore.dev>
In-Reply-To: <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r948764946
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-autoconfig.nix b/nixos/modules/services/networking/go-autoconfig.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +      settings = mkOption {
> +        default = { };
> +        description = ''
> +          Configuration for go-autoconfig. See <link
> +          xlink:href="https://github.com/L11R/go-autoconfig/blob/master/config.yml"/>
> +          for more information.
> +        '';

```suggestion
        description = mdDoc ''
          Configuration for go-autoconfig. See
          <gttps://github.com/L11R/go-autoconfig/blob/master/config.yml>
          for more information.
        '';
```
