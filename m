From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Thu, 25 May 2023 19:20:31 +0000
Message-ID: <228288.rc1205920324@nixpkgs.nixlore.dev>
In-Reply-To: <228288.patch.fd3f5471b0c2@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.patch.fd3f5471b0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1205920324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +          type = with types; nullOr str;
> +          default = null;
> +          description = mdDoc ''
> +            MQTT password.
> +
> +            It is highly suggested to use here replacement through
> +            environmentFiles as otherwise the password is put world readable to
> +            the store.

We should only offer that option
