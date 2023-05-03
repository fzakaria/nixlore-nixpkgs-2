From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Wed, 03 May 2023 06:48:14 +0000
Message-ID: <195082.rc1183295649@nixpkgs.nixlore.dev>
In-Reply-To: <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.patch.549fd5352035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r1183295649
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
> @@ -0,0 +1,296 @@
> [...]
> +          ]
> +        '';
> +        description = mdDoc "Processes that are left alone.";
> +      };
> +    };
> +  };
> +
> +  config = {

Looks like there is no way to disable this module.
```suggestion
  config = mkIf cfg.enable {
```
