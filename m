From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Sun, 25 Apr 2021 18:32:31 +0000
Message-ID: <120297.rc619857157@nixpkgs.nixlore.dev>
In-Reply-To: <120297.rc618937693@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.rc618937693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r619857157
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -347,6 +347,7 @@ in
>        #mailman = 316;  # removed 2019-08-30
>        zigbee2mqtt = 317;
>        # shadow = 318; # unused
> +      unifi-video = 319;

Ah ok cool I wasn't aware of that mechanism, I was using existing modules as a reference which were using static uid/gid. I've now implemented this suggestion.
