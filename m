From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 08:20:17 +0000
Message-ID: <170953.rc890920827@nixpkgs.nixlore.dev>
In-Reply-To: <170953.r997722176@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.r997722176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r890920827
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +      description = ''
> +        Do not modify originals directory (reduced functionality).
> +      '';
> +    };
> +
> +    originalsDir = mkOption {
> +      type = types.str;
> +      example = "/mnt/nas/photos";

Why is this not a path 🤔 ?
