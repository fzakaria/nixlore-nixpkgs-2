From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 23:01:22 +0000
Message-ID: <170953.rc891774925@nixpkgs.nixlore.dev>
In-Reply-To: <170953.r998932149@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.r998932149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891774925
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +      type = types.path;
> +      example = "/mnt/nas/photos";
> +      description = "Path to your photos.";
> +    };
> +
> +    dataDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/photoprism";

Let's not make this configurable.
