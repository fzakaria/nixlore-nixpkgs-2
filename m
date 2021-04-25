From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Sun, 25 Apr 2021 23:15:57 +0000
Message-ID: <120638.rc619895088@nixpkgs.nixlore.dev>
In-Reply-To: <120638.rc619894032@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.rc619894032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r619895088
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrfs/default.nix b/pkgs/development/python-modules/btrfs/default.nix
> @@ -1,22 +1,31 @@
> [...]
> +
>    meta = with lib; {
>      description = "Inspect btrfs filesystems";
>      homepage = "https://github.com/knorrie/python-btrfs";
>      license = licenses.lgpl3Plus;
> -    platforms = platforms.linux;
> -    maintainers = [ maintainers.evils ];
> +    platforms = platforms.linux ++ platforms.darwin;

nvm, just read the initial comment in its entirety
