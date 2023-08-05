From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Sat, 05 Aug 2023 12:28:43 +0000
Message-ID: <247118.rc1285041906@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1285041906
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,343 @@
> [...]
> +
> +    logLevel = mkOption {
> +      type = types.enum [ "ERROR" "WARN" "INFO" "DEBUG" ];
> +      default = "INFO";
> +      description = lib.mdDoc "Log level of the netbird services.";
> +    };
> +
> +    enableDeviceAuthorizationFlow = mkEnableOption "device authoriztion flow for netbird." // { default = true; };

```suggestion
    enableDeviceAuthorizationFlow = mkEnableOption "device authorization flow for netbird." // { default = true; };
```
