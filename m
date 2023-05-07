From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 07 May 2023 19:59:22 +0000
Message-ID: <230380.rc1186906505@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1186735170@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1186735170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1186906505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-server.nix b/nixos/modules/services/home-automation/zwave-js-server.nix
> @@ -0,0 +1,139 @@
> [...]
> +in {
> +
> +  options.services.zwave-js-server = {
> +    enable = mkEnableOption (mdDoc "Start the zwave-js-server on boot");
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.nodePackages."@zwave-js/server";

Yes, it is new and shiny, but gets used more and more every day.
