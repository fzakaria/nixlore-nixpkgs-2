From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sat, 25 Nov 2023 19:13:17 +0000
Message-ID: <259629.rc1405205686@nixpkgs.nixlore.dev>
In-Reply-To: <259629.rc1405001717@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.rc1405001717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1405205686
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -1,45 +1,33 @@
> [...]
> +, pcre, python3, qtsvg, qttools, bluez
> +, wrapQtAppsHook, desktopToDarwinBundle
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pulseview";
> -  version = "0.4.2";
> +  version = "nightly-2023-10-21";

> But if this is what stops this from getting merged, I'll change it to unstable.

Just a matter of preference I guess. In any case, I can't merge anyway.
