From: "celestefox" <celestefox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88xxau-aircrack: fc0194 -> c0ce81
Date: Fri, 30 Apr 2021 05:52:24 +0000
Message-ID: <121229.rc623628110@nixpkgs.nixlore.dev>
In-Reply-To: <121229.rc623626374@nixpkgs.nixlore.dev>
References: <121229@nixpkgs.nixlore.dev> <121229.rc623626374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121229#discussion_r623628110
X-GitHub-Login: celestefox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix b/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
> @@ -2,14 +2,14 @@
>  
>  stdenv.mkDerivation rec {
>    name = "rtl88xxau-aircrack-${kernel.version}-${version}";
> -  rev = "fc0194c1d90453bf4943089ca237159ef19a7374";
> +  rev = "c0ce81745eb3471a639f0efd4d556975153c666e";
>    version = "${builtins.substring 0 6 rev}";

No clue. No mention in the initial PR of why and the only thing to touch the file so far was a global change.
