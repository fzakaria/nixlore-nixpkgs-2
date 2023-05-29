From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dk: init at 1.9
Date: Mon, 29 May 2023 03:33:34 +0000
Message-ID: <234680.rc1208810848@nixpkgs.nixlore.dev>
In-Reply-To: <234680.patch.6baf8f90a439@nixpkgs.nixlore.dev>
References: <234680@nixpkgs.nixlore.dev> <234680.patch.6baf8f90a439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234680#discussion_r1208810848
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dk.nix b/nixos/modules/services/x11/window-managers/dk.nix
> @@ -0,0 +1,36 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.xserver.windowManager.session = singleton {
> +      name  = "dk";
> +      start = ''

```suggestion
      name = "dk";
      start = ''
```

No need for such pretty spacing.
