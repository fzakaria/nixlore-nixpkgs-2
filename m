From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Tue, 19 Oct 2021 04:14:17 +0000
Message-ID: <130151.rc731479224@nixpkgs.nixlore.dev>
In-Reply-To: <130151.rc730340863@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.rc730340863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r731479224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/audiotube.nix b/pkgs/applications/plasma-mobile/audiotube.nix
> @@ -0,0 +1,61 @@
> [...]
> +, ki18n
> +, kirigami2
> +, qtmultimedia
> +, qtquickcontrols2
> +, python3Packages
> +}:
> +
> +mkDerivation rec {

I think so cause I remember using it together with `libsForQt5.callPackage` and everything just working.
