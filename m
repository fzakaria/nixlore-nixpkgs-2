From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/chisel-server: add module
Date: Thu, 29 Sep 2022 18:07:55 +0000
Message-ID: <193553.rc983879097@nixpkgs.nixlore.dev>
In-Reply-To: <193553.patch.02c199b70f6f@nixpkgs.nixlore.dev>
References: <193553@nixpkgs.nixlore.dev> <193553.patch.02c199b70f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193553#discussion_r983879097
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/chisel-server.nix b/nixos/modules/services/networking/chisel-server.nix
> @@ -0,0 +1,99 @@
> [...]
> +      };
> +      port = mkOption {
> +        description = mdDoc "Port to listen on, falls back to 8080";
> +        type = with types; nullOr int;
> +        default = null;
> +      };
> +      authfile = mkOption {
> +        description = mdDoc "Path to auth.json file.";

This is the only description with a "." at the end. It would be nice to have consistence here :)
