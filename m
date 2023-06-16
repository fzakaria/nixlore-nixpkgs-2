From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:50:24 +0000
Message-ID: <237824.rc1231973516@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231475499@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231475499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231973516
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

nothing actionable for you if you don't already know that it supports ipv6 properly (in which cases `host = "localhost"` usually *should* listen on both ipv4 and ipv6). feel free to ignore this, we're mostly just frustrated that ipv4 is *still* the only thing most people care about.
