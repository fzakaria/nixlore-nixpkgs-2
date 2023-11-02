From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Thu, 02 Nov 2023 08:10:47 +0000
Message-ID: <230380.rc1379727154@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1379428368@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1379428368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1379727154
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,147 @@
> [...]
> +      type = lib.types.submodule {
> +        freeformType = settingsFormat.type;
> +
> +        options = {
> +          storage = {
> +            cacheDir = mkOption {
> +              type = types.path;
> +              default = "/var/cache/zwave-js";

Makes sense, thanks
