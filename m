From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: expose dbus
Date: Wed, 08 Mar 2023 12:14:36 +0000
Message-ID: <218530.rc1129336956@nixpkgs.nixlore.dev>
In-Reply-To: <218530.rc1129336304@nixpkgs.nixlore.dev>
References: <218530@nixpkgs.nixlore.dev> <218530.rc1129336304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218530#discussion_r1129336956
X-GitHub-Login: K900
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

I've seen both options in nixpkgs, this seems a bit more readable to me but I'm open to suggestions.
