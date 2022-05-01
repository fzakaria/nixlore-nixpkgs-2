From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Sun, 01 May 2022 17:58:54 +0000
Message-ID: <170953.rc862504126@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc862493735@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc862493735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r862504126
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +
> +    databaseDriver = mkOption {
> +      type = types.enum [ "sqlite" "mysql" ];
> +      default = "sqlite";
> +      description = ''
> +        Database driver, select mysql to use an embedded database.
> +
> +        Photoprism recommends a maria database (using the

Thank you!
