From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Thu, 08 Jul 2021 02:16:20 +0000
Message-ID: <129468.rc665821509@nixpkgs.nixlore.dev>
In-Reply-To: <129468.r701583085@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.r701583085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r665821509
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream.nix b/nixos/modules/services/network-filesystems/litestream.nix
> @@ -0,0 +1,57 @@
> [...]
> +      type = types.lines;
> +    };
> +
> +    environmentFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = "/run/secrets/litestream";
> +      description = ''

Might be worth linking the systemd man entry on how this file should look. Or any other context which might give users an idea.
