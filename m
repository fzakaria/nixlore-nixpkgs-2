From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 19 Oct 2023 13:49:42 +0000
Message-ID: <258558.rc1365578970@nixpkgs.nixlore.dev>
In-Reply-To: <258558.r1687781537@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.r1687781537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1365578970
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +            type = types.enum [ 1 2 3 ];
> +            default = 2;
> +            description = "The level of logging verbosity: 1:Error 2:Info 3:Debug";
> +          };
> +        };
> +      };
> +      default = {};
> +      description = "Configuration for c2FmZQ-server, see `help` for supported values.";

```suggestion
      description = ''
        Configuration for c2FmZQ-server passed as CLI arguments. 
        Run `c2FmZQ-server help` for supported values.
      '';
```
