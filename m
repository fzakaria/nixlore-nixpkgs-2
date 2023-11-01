From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Wed, 01 Nov 2023 21:40:48 +0000
Message-ID: <230380.rc1379360948@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1378215459@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1378215459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1379360948
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,150 @@
> [...]
> +  defaultConfig = {
> +  };
> +  mergedConfigFile = "/run/zwave-js/config.json";
> +  settingsFormat = pkgs.formats.json {};
> +in {
> +
> +  options.services.zwave-js = {
> +    enable = mkEnableOption (mdDoc "Start the zwave-js server on boot");

Didn't know that, thanks
