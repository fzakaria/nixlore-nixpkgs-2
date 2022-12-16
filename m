From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: init
Date: Fri, 16 Dec 2022 15:49:57 +0000
Message-ID: <171875.rc1050901689@nixpkgs.nixlore.dev>
In-Reply-To: <171875.patch.c770b44aff6e@nixpkgs.nixlore.dev>
References: <171875@nixpkgs.nixlore.dev> <171875.patch.c770b44aff6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171875#discussion_r1050901689
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -0,0 +1,332 @@
> [...]
> +          };
> +          default = "http_status:404";
> +        };
> +      };
> +    };
> +  };
> +
> +  config = {

This isn't guarded by `cfg.enable` ([h/t](https://matrix.to/#/!kjdutkOsheZdjqYmqp%3Anixos.org/%24hlIEO5iBVw7bgtAmc9xtvHNLb8lzfbzbET7bhYAIjEE)).
