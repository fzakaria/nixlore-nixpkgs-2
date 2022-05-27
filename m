From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Fri, 27 May 2022 16:57:52 +0000
Message-ID: <171380.rc883788456@nixpkgs.nixlore.dev>
In-Reply-To: <171380.patch.278cef0e063d@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev> <171380.patch.278cef0e063d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#discussion_r883788456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchurl, pkg-config, libzip, glib, libusb1, libftdi1, check
>  , libserialport, librevisa, doxygen, glibmm, python
> -, version ? "0.5.1", sha256 ? "171b553dir5gn6w4f7n37waqk62nq2kf1jykx4ifjacdz5xdw3z4", doInstallCheck ? true
> +, version ? "0.5.2", sha256 ? "sha256-TTQfkLYiDT6MslHaz3JsQRZShWEiSPLFLRXfRZChzjw=", doInstallCheck ? true

Why is this not inlined?
