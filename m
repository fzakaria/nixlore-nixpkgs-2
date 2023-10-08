From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 09:06:02 +0000
Message-ID: <259629.rc1349656840@nixpkgs.nixlore.dev>
In-Reply-To: <259629.rc1349650041@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.rc1349650041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349656840
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -1,45 +1,38 @@
> [...]
> +, pcre, python3, qtsvg, qttools, bluez, util-linux, libselinux, libsepol
> +, wrapQtAppsHook, desktopToDarwinBundle
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pulseview";
> -  version = "0.4.2";
> +  version = "nightly-2023-06-16";

Oh, yes, that is true.

However, the project themselves calls it nightly and there was a lot of heated discussion about the nightlies being called "unstable", I think some people might feel attacked.
This is what a project member wanted it to be called.

So, IMO, better to stick with nightly.
