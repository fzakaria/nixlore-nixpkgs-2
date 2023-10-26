From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 01:51:01 +0000
Message-ID: <258558.rc1372482886@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372482886
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +            default = 2;
> +            description = "The level of logging verbosity: 1:Error 2:Info 3:Debug";
> +          };
> +        };
> +      };
> +      description = ''
> +        Configuration for c2FmZQ-server passed as CLI arguments.
> +        Run `c2FmZQ-server help` for supported values.

```suggestion
        Run {command}`c2FmZQ-server help` for supported values.
```
