From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 18:08:32 +0000
Message-ID: <244907.rc1483394381@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1483365304@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1483365304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483394381
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/direct-boot.nix b/nixos/modules/system/boot/loader/direct-boot.nix
> @@ -0,0 +1,24 @@
> [...]
> +in
> +{
> +  meta = {
> +    maintainers = with maintainers; [ raitobezarius ];
> +  };
> +
> +  options.boot.loader.directBoot = utils.mkBootLoaderOption {
> +    enable = mkEnableOption (lib.mdDoc "a direct boot 'fake bootloader'");

Sure, we can do that.
