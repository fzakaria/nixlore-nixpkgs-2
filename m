From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 15:46:29 +0000
Message-ID: <135601.rc698600497@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698035988@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698035988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698600497
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +  options = {
> +    services.code-server = {
> +      enable = mkEnableOption "enable code-server";
> +
> +      package = mkOption {
> +        default = pkgs.code-server;
> +        defaultText = "pkgs.code-server";
> +        description = "Which code-server derivation to use";

Got it :+1:
