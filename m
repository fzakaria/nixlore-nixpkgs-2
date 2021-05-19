From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8814au: move to a more maintained fork
Date: Wed, 19 May 2021 06:39:56 +0000
Message-ID: <123632.rc634952559@nixpkgs.nixlore.dev>
In-Reply-To: <123632.rc634946311@nixpkgs.nixlore.dev>
References: <123632@nixpkgs.nixlore.dev> <123632.rc634946311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123632#discussion_r634952559
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8814au/default.nix b/pkgs/os-specific/linux/rtl8814au/default.nix
> @@ -31,9 +31,8 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Realtek 8814AU USB WiFi driver";
> -    homepage = "https://github.com/zebulon2/rtl8814au";
> -    license = licenses.gpl2;
> +    homepage = "https://github.com/morrownr/8814au";
> +    license = licenses.gpl2Only;
>      maintainers = [ maintainers.lassulus ];
> -    platforms = [ "x86_64-linux" "i686-linux" ];

well since this can't be compiled without the kernel anyway, not setting it should be fine?
