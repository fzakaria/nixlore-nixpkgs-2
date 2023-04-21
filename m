From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Fri, 21 Apr 2023 11:22:45 +0000
Message-ID: <226830.rc1173656070@nixpkgs.nixlore.dev>
In-Reply-To: <226830.patch.8ed86700a2d3@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.patch.8ed86700a2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1173656070
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/alice-lg.nix b/nixos/modules/services/networking/alice-lg.nix
> @@ -0,0 +1,108 @@
> [...]
> +        default = { };
> +        description = lib.mdDoc ''
> +          System-wide configuration for GameMode (/etc/gamemode.ini).
> +          alice-lg configuration, for configuration options see the example on [github](https://github.com/alice-lg/alice-lg/blob/main/etc/alice-lg/alice.example.conf)
> +        '';
> +        example = literalExpression ''
> +          {
> +

```suggestion
```
