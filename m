From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Sat, 04 Nov 2023 20:54:04 +0000
Message-ID: <248682.rc1382457538@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1381353208@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1381353208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382457538
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -62,7 +63,17 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [
>      gtk4
> -    vte-gtk4
> +    (vte-gtk4.overrideAttrs (old: {

> my advise is to wait until 0.74 lands https://github.com/NixOS/nixpkgs/pull/247766

You haven't get the point. :) We don't need 0.73, we need development branch. Sixel support is not in release versions.
