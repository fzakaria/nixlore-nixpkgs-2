From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: expose dbus
Date: Wed, 08 Mar 2023 12:14:02 +0000
Message-ID: <218530.rc1129336304@nixpkgs.nixlore.dev>
In-Reply-To: <218530.patch.d8d8b55e7dcc@nixpkgs.nixlore.dev>
References: <218530@nixpkgs.nixlore.dev> <218530.patch.d8d8b55e7dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218530#discussion_r1129336304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -282,6 +284,12 @@ in
>            `murmur` is running.
>          '';
>        };
> +
> +      dbus = mkOption {
> +        type = types.enum [ null "session" "system" ];

Shouldn't this be nullOr types.enum?
