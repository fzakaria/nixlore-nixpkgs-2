From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-secret-service: unstable-2020-04-12 -> unstable-2022-03-21
Date: Mon, 11 Jul 2022 13:55:23 +0000
Message-ID: <168879.rc917962834@nixpkgs.nixlore.dev>
In-Reply-To: <168879.patch.d9119dbbdfc3@nixpkgs.nixlore.dev>
References: <168879@nixpkgs.nixlore.dev> <168879.patch.d9119dbbdfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168879#discussion_r917962834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pass-secret-service.nix b/nixos/tests/pass-secret-service.nix
> @@ -0,0 +1,74 @@
> [...]
> +      imports = [ ./common/user-account.nix ];
> +
> +      systemd.packages = [
> +        pkgs.pass-secret-service
> +      ];
> +      services.dbus.packages = [
> +        pkgs.pass-secret-service
> +      ];

This should probably be a nixos module to make things easier.
