From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Sat, 24 Dec 2022 12:10:39 +0000
Message-ID: <207194.rc1056807866@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.51c5aae874bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1056807866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,366 @@
> [...]
> +      envFile = mkOption {
> +        type = types.str;
> +        description = lib.mdDoc "Pixelfed .env file used to configure the application";
> +        default = ''
> +        ENABLE_CONFIG_CACHE=true
> +        APP_NAME=Pixelfed
> +        APP_ENV=production
> +        APP_DEBUG=true

```suggestion
        APP_DEBUG=false
```
