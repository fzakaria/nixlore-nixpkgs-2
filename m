From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/grub: Fixes to allow flicker-free boot, themes and bug fixes
Date: Wed, 02 Aug 2023 01:26:09 +0000
Message-ID: <220263.rc1281288184@nixpkgs.nixlore.dev>
In-Reply-To: <220263.rc1132940209@nixpkgs.nixlore.dev>
References: <220263@nixpkgs.nixlore.dev> <220263.rc1132940209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220263#discussion_r1281288184
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -57,6 +57,7 @@ let
>        storePath = config.boot.loader.grub.storePath;
>        bootloaderId = if args.efiBootloaderId == null then "${config.system.nixos.distroName}${efiSysMountPoint'}" else args.efiBootloaderId;
>        timeout = if config.boot.loader.timeout == null then -1 else config.boot.loader.timeout;
> +      timeoutStyle = cfg.timeoutStyle;

https://github.com/NixOS/nixpkgs/pull/220263/files#diff-713d422d999999a630d109add2653608eb7eacade640f61f781ec521c47afb7eR91
