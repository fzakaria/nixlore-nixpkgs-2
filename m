From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 26 Apr 2021 18:23:18 +0000
Message-ID: <119719.rc620543245@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619719547@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619719547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r620543245
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +
> +    seafilePackage = mkOption {
> +      type = types.package;
> +      description = "Which package to use for the seafile server.";
> +      default = pkgs.seafile-server;
> +    };
> +
> +    seahubSecretKeyFile = mkOption {

Indeed that's cleaner :+1:
