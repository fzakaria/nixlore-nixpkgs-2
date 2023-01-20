From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Fri, 20 Jan 2023 18:18:30 +0000
Message-ID: <207567.rc1082910433@nixpkgs.nixlore.dev>
In-Reply-To: <207567.rc1082531134@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.rc1082531134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1082910433
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,155 @@
> [...]
> +      type = lib.types.port;
> +      default = 2342;
> +      description = lib.mdDoc ''
> +        Web interface port.
> +      '';
> +    };
> +
> +    originalsPath = lib.mkOption {

photoprism can not start without this parameter... Therefore i made it mandatory.
