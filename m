From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/hadoop: Add HA services and HTTPFS
Date: Wed, 03 Nov 2021 14:55:56 +0000
Message-ID: <144239.rc742026648@nixpkgs.nixlore.dev>
In-Reply-To: <144239.rc742007439@nixpkgs.nixlore.dev>
References: <144239@nixpkgs.nixlore.dev> <144239.rc742007439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144239#discussion_r742026648
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -628,6 +629,7 @@ in
>        restic = 291;
>        openvpn = 292;
>        # meguca = 293; # removed 2020-08-21
> +      httpfs = 293;

Hm... probably. unlike the other Hadoop services, it only has a temporary local storage that can be discarded. I'll make changes in prestart to do that and see how it works.
