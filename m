From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:41:51 +0000
Message-ID: <237824.rc1231964252@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231558821@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231558821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231964252
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,136 @@
> [...]
> +        ''}
> +      '';
> +    };
> +
> +    services.tomcat = {
> +      enable = true;
> +      webapps = [
> +        cfg.clientPackage

Yeah,... the guacamole server alone is not useful, you need the client that goes with it.

And the default client is using Tomcat.
