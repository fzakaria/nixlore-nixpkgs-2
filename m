From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mlterm: darwin support
Date: Sat, 07 Nov 2020 17:13:32 +0000
Message-ID: <102226.rc519197709@nixpkgs.nixlore.dev>
In-Reply-To: <102226.rc519195774@nixpkgs.nixlore.dev>
References: <102226@nixpkgs.nixlore.dev> <102226.rc519195774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102226#discussion_r519197709
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -18,9 +19,25 @@ stdenv.mkDerivation rec {
> [...]
> +    libX11
> +    gdk-pixbuf.dev
> +    cairo
> +    libXft
> +    gtk3
> +    harfbuzz
> +    fribidi
> +  ] ++ lib.optional (!stdenv.isDarwin) [

Odd that it worked anyways. The Linux drv had its arguments in a different order but was the same otherwise.
