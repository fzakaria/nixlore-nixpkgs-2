From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Thu, 25 May 2023 19:22:09 +0000
Message-ID: <228288.rc1205921613@nixpkgs.nixlore.dev>
In-Reply-To: <228288.patch.dd4eec64aba5@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.patch.dd4eec64aba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1205921613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bcg.nix b/nixos/modules/services/misc/bcg.nix
> @@ -0,0 +1,176 @@
> [...]
> +      mqtt = {
> +        host = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1";
> +          description = mdDoc "Host where MQTT server is running.";
> +        };
> +        port = mkOption {
> +          type = types.int;

```suggestion
          type = types.port;
```
