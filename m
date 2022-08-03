From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Wed, 03 Aug 2022 16:32:03 +0000
Message-ID: <184973.rc936908538@nixpkgs.nixlore.dev>
In-Reply-To: <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.patch.2e1d8befa748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r936908538
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-autoconfig.nix b/nixos/modules/services/networking/go-autoconfig.nix
> @@ -0,0 +1,84 @@
> [...]
> +    services.go-autoconfig = {
> +
> +      enable = mkEnableOption "IMAP/SMTP autodiscover feature for mail clients";
> +
> +      port = mkOption {
> +        type = types.port;
> +        default = 1323;
> +        description = "Port to listen on (use 0 for random port).";

```suggestion
        description = mdDoc "Port to listen on (use 0 for random port).";
```
on all other options too. :)
