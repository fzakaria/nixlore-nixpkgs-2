From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 01:53:40 +0000
Message-ID: <109393.rc557813227@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.35a9d23b82ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r557813227
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''HTTP API listen address (default ":1633")'';
> +      };
> +
> +      data-dir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/bee/";

How is this directory being provisioned for the user?
