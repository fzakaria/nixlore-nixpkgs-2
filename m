From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:45:27 +0000
Message-ID: <237824.rc1231968234@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231475499@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231475499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231968234
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,136 @@
> [...]
> +        default = "/etc/guacamole";
> +        description = lib.mdDoc ''
> +          Location of $GUACAMOLE_HOME
> +        '';
> +      };
> +
> +      host = lib.mkOption {
> +        default = "127.0.0.1";

Looks like this is what `guacd` requires. I haven't tried with an IPV6, maybe it works.

What do you have in mind?
