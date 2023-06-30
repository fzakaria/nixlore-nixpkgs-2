From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 12:05:33 +0000
Message-ID: <228288.rc1247788899@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205920392@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205920392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247788899
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +      mqtt = {
> +        host = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1";
> +          description = mdDoc "Host where MQTT server is running.";
> +        };
> +        port = mkOption {
> +          type = types.int;

👍
