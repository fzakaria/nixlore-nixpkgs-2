From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Sun, 08 Jan 2023 22:57:48 +0000
Message-ID: <208712.rc1064216209@nixpkgs.nixlore.dev>
In-Reply-To: <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1064216209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +        "pm.max_children" = 32;
> +        "pm.start_servers" = 2;
> +        "pm.min_spare_servers" = 2;
> +        "pm.max_spare_servers" = 4;
> +        "pm.max_requests" = 500;
> +      };
> +      description = mdDoc ''
> +        Options for the Cloudlog PHP pool. See the documentation on `php-fpm.conf`

You mean the man page? That is not clear from the description.
