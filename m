From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tuxedo-keyboard build on kernel >= 6.4
Date: Sun, 02 Jul 2023 17:14:48 +0000
Message-ID: <240276.rc1249641235@nixpkgs.nixlore.dev>
In-Reply-To: <240276.rc1249532425@nixpkgs.nixlore.dev>
References: <240276@nixpkgs.nixlore.dev> <240276.rc1249532425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240276#discussion_r1249641235
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -2,15 +2,17 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tuxedo-keyboard-${kernel.version}";
> -  version = "3.2.5";
> +  version = "unstable-2023-06-19";

will add a comment!
