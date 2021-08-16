From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] premid: init at 2.3.2
Date: Mon, 16 Aug 2021 15:16:41 +0000
Message-ID: <134316.rc689628567@nixpkgs.nixlore.dev>
In-Reply-To: <134316.rc689528800@nixpkgs.nixlore.dev>
References: <134316@nixpkgs.nixlore.dev> <134316.rc689528800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134316#discussion_r689628567
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/premid/default.nix b/pkgs/applications/misc/premid/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
> +, libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence
> +, mesa, nspr, nss, pango, systemd, libappindicator-gtk3, libdbusmenu
> +}:
> +
> +let
> +  name = "PreMiD";
> +in stdenv.mkDerivation rec {

That's how app devs cased it
