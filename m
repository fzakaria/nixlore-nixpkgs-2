From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 15:08:02 +0000
Message-ID: <107798.rc549380197@nixpkgs.nixlore.dev>
In-Reply-To: <107798.rc549376927@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev> <107798.rc549376927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#discussion_r549380197
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -61,31 +41,27 @@ in
> [...]
> -          type = types.nullOr types.str;
> -          default = null;
> -          description = ''
> -            The name of the interface to pull the advertise_addr from.
> -          '';
> -        };
> +      settings = mkOption {
> +        type = format.type;

Fixed. What are you running to detect this, and how can I run it?
