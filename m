From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Sat, 09 Jan 2021 00:46:57 +0000
Message-ID: <108745.rc554263401@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc553926216@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc553926216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r554263401
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    secretsFile = mkOption {
> +      type = with types; nullOr path;
> +      default = null;
> +      description = "Path to file containing secrets for Pomerium, in systemd EnvironmentFile format.";

Mentioned the man page, which is I think the canonical place for this documentation.
