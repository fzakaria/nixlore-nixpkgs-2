From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Thu, 15 Jun 2023 21:36:15 +0000
Message-ID: <237824.rc1231558821@nixpkgs.nixlore.dev>
In-Reply-To: <237824@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231558821
X-GitHub-Login: SuperSandro2000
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

the client package is put into tomcat!?
