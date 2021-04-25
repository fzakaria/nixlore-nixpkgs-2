From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Sun, 25 Apr 2021 12:16:29 +0000
Message-ID: <120297.rc619806506@nixpkgs.nixlore.dev>
In-Reply-To: <120297.rc618937693@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.rc618937693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r619806506
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      unifi-video = 319;

Hmm, you still shouldn't need a static uid/gid; you can just let the system generate one for the user when it's added. See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md.
