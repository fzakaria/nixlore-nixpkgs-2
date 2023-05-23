From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Tue, 23 May 2023 06:41:07 +0000
Message-ID: <232862.rc1201611920@nixpkgs.nixlore.dev>
In-Reply-To: <232862.rc1200940956@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.rc1200940956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1201611920
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gotosocial.nix b/nixos/modules/services/web-apps/gotosocial.nix
> @@ -0,0 +1,176 @@
> [...]
> +
> +    db-type = "sqlite";
> +    db-address = "/var/lib/gotosocial/database.sqlite";
> +  };
> +  gotosocial-admin = pkgs.writeShellScriptBin "gotosocial-admin" ''
> +    exec systemd-run \
> +      -u gotosocial-admin.service \
> +      -p DynamicUser=yes \

Removed
