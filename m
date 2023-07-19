From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Wed, 19 Jul 2023 16:53:45 +0000
Message-ID: <243242.rc1268354232@nixpkgs.nixlore.dev>
In-Reply-To: <243242.rc1268315400@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.rc1268315400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1268354232
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -89,6 +88,7 @@
>  , withCompression ? true  # adds bzip2, lz4, xz and zstd
>  , withCoredump ? true
>  , withCryptsetup ? true
> +, withRepart ? true

I guess :>
