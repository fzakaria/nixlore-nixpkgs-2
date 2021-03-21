From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Sun, 21 Mar 2021 20:58:27 +0000
Message-ID: <113994.rc598336940@nixpkgs.nixlore.dev>
In-Reply-To: <113994.rc598267286@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev> <113994.rc598267286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r598336940
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
> @@ -0,0 +1,159 @@
> [...]
> +  options = {
> +    services.calibre-web = {
> +      enable = mkEnableOption "Calibre-Web";
> +
> +      listen = {
> +        ip = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1";

hum for some reason it does not listen on both ipv6 and ipv4 at the same time, and it does not accept several ip addresses with several -i options...
