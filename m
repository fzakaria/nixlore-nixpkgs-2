From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Sun, 05 Mar 2023 21:53:09 +0000
Message-ID: <218545.rc1125740987@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1125704034@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1125704034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1125740987
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -0,0 +1,341 @@
> [...]
> +      type = types.attrsOf (types.submodule serverOptions);
> +      default = {};
> +      example = {
> +        "wg-tunnel" = {
> +          port = 443;
> +          enableHTTPS = true;
> +          tlsCertificate = "/var/lib/acme/example.com/fullchain.pem";
> +          tlsKey = "/var/lib/acme/example.com/key.pem";

Added the option `useACMEHost`
