From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Wed, 20 Oct 2021 00:45:48 +0000
Message-ID: <130151.rc732338066@nixpkgs.nixlore.dev>
In-Reply-To: <130151.rc730340863@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.rc730340863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r732338066
X-GitHub-Login: samueldr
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

Can't see how it would work, and grepping around for `buildPythonApplication` I can't see any in "kde sauce" `mkDerivation`, which reminder here, do more than even the one from `libsForQt5.callPackage`.

Also note that I know next to nothing to how python things work generally, and then not really much more in Nixpkgs. I'll be glad to apply changes, but it looks like some other packages will need similar fixes if it is possible.
