From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Mon, 18 Oct 2021 20:08:22 +0000
Message-ID: <130151.rc731279383@nixpkgs.nixlore.dev>
In-Reply-To: <130151.rc730340863@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.rc730340863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r731279383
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

Does `buildPythonApplication` automatically composes with the specially injected `mkDerivation`? Remember that this is not `stdenv.mkDerivation`, but a special cased variant with multiple differences.
