From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pam: enable unlocking ZFS home dataset
Date: Sat, 29 Apr 2023 18:28:15 +0000
Message-ID: <228956.rc1181112680@nixpkgs.nixlore.dev>
In-Reply-To: <228956@nixpkgs.nixlore.dev>
References: <228956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228956#discussion_r1181112680
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -137,6 +138,7 @@ let
>          "--sysconfdir=/etc"
>          "--localstatedir=/var"
>          "--enable-systemd"
> +        "--enable-pam"

What is the closure size increase by adding PAM to the build?
