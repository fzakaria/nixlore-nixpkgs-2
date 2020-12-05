From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 05 Dec 2020 09:53:43 +0000
Message-ID: <98234.rc536631395@nixpkgs.nixlore.dev>
In-Reply-To: <98234.rc532221999@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.rc532221999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r536631395
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cfg = config.services.n8n;
> +  format = pkgs.formats.json {};
> +  configFile = format.generate "n8n.json" cfg.settings;
> +in
> +{
> +  options.services.n8n = {
> +
> +    enable = mkEnableOption "n8n server.";

This is still unfixed @freezeboy .
