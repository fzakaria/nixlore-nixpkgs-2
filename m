From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 05 Mar 2023 17:29:26 +0000
Message-ID: <218545.rc1125704561@nixpkgs.nixlore.dev>
In-Reply-To: <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.patch.2cc3a13bd246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1125704561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,341 @@
> [...]
> +      };
> +
> +      port = mkOption {
> +        description = mdDoc "Server port to connect to.";
> +        type = types.port;
> +      };
> +
> +      enableHTTPS = mkOption {

Thats insecure, right? We don't want to promote insecure defaults
