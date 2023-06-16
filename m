From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:54:42 +0000
Message-ID: <237824.rc1231978218@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231475499@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231475499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231978218
X-GitHub-Login: pennae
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

see, that's exactly the problem. but eh.
