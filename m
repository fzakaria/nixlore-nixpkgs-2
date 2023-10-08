From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 15:34:33 +0000
Message-ID: <259629.rc1349735025@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.8b712406e6e7@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.8b712406e6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349735025
X-GitHub-Login: panicgh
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

If this should refer to the author date of the [commit](https://sigrok.org/gitweb/?p=pulseview.git;a=commit;h=3d396c8e797847eb0bcc3fc6901837c32acb2e7d), then it should be 2023-0**7**-16. If it shall refer to the committer date, then it should be 2023-09-27.
