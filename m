From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generations-dir: Improve symlinking in `/boot`
Date: Sun, 18 Feb 2024 17:20:02 +0000
Message-ID: <198728.rc1493809601@nixpkgs.nixlore.dev>
In-Reply-To: <198728.rc1485123710@nixpkgs.nixlore.dev>
References: <198728@nixpkgs.nixlore.dev> <198728.rc1485123710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198728#discussion_r1493809601
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix b/nixos/modules/system/boot/loader/generations-dir/generations-dir.nix
> @@ -47,6 +47,28 @@ in
>          '';
>        };
>  
> +      copyDefault = mkOption {
> +        default = versionOlder config.system.stateVersion "23.11";

Fixed the `stateVersion`
