From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 24 Dec 2022 22:14:55 +0000
Message-ID: <207194.rc1056877678@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1056807860@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1056807860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1056877678
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,366 @@
> [...]
> +  options.services = {
> +    pixelfed = {
> +      enable = mkEnableOption (lib.mdDoc "the pixelfed service");
> +
> +      envFile = mkOption {
> +        type = types.str;
> +        description = lib.mdDoc "Pixelfed .env file used to configure the application";
> +        default = ''

The env thing has been revamped in the latest commit
