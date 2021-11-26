From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 26 Nov 2021 12:17:46 +0000
Message-ID: <124602.rc757455915@nixpkgs.nixlore.dev>
In-Reply-To: <124602.rc757427169@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev> <124602.rc757427169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r757455915
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -70,6 +70,7 @@ let
>        ln -s ${config.system.build.etc}/etc $out/etc
>        ln -s ${config.system.path} $out/sw
>        ln -s "$systemd" $out/systemd
> +      ln -s ${config.system.build.users-groups-spec} $out/users-groups.json

> Maybe we should stop cluttering $out

Where would you be comfortable seeing this file?
