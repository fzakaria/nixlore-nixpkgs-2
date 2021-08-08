From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Sun, 08 Aug 2021 18:08:19 +0000
Message-ID: <133166.rc684809704@nixpkgs.nixlore.dev>
In-Reply-To: <133166.patch.bc3bca822a32@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev> <133166.patch.bc3bca822a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#discussion_r684809704
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -486,19 +486,19 @@ in
>        mopidy = 130;
>        docker = 131;
>        gdm = 132;
> -      #dhcpcd = 133; # unused
> +      dhcpd = 133;

I guess changing the name here was intentional?
