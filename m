From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan:unstable-2020-08-03 -> unstable-2020-07-23
Date: Mon, 03 Aug 2020 21:26:40 +0000
Message-ID: <94621.rc464671114@nixpkgs.nixlore.dev>
In-Reply-To: <94621.patch.c4c304e6865a@nixpkgs.nixlore.dev>
References: <94621@nixpkgs.nixlore.dev> <94621.patch.c4c304e6865a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94621#discussion_r464671114
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -24,20 +25,25 @@ stdenv.mkDerivation rec {
>      install -Dm 755 "$i" "$out/share/$i"
>      done
>      # Install doc files:
> -    install -D COPYING  "$out/share/doc/COPYING"
> +    install -D COPYING  "$out/share/doc/$pname/COPYING"
>      install -D README.md  "$out/share/doc/README.md"

Same here.
