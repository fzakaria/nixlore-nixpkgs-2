From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 30 Jul 2023 06:06:16 +0000
Message-ID: <218441.rc1278515474@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1118088501@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1118088501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1278515474
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,100 @@
> [...]
> +      "evdev" # for entering pw
> +      "bochs"
> +    ];
> +
> +    #boot.initrd.services.udev.packages = [ pkgs.libinput.out ];
> +
> +    boot.initrd.systemd = {
> +      storePaths = with pkgs; [

Done.
