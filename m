From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 15:29:25 +0000
Message-ID: <153987.rc780678558@nixpkgs.nixlore.dev>
In-Reply-To: <153987.rc780676852@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.rc780676852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780678558
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -0,0 +1,79 @@
> [...]
> +          description = "WHich MTR package to use.";
> +        };
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.mtr-exporter = {

you can also run `systemd-analyze security your.service` and add all that which makes sense. adding instructions on how to do that feels more useful than a template that'll become dated and maybe misleading.
