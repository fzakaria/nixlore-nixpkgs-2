From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volumeicon: use github as source
Date: Sun, 31 Jul 2022 18:59:03 +0000
Message-ID: <184253.rc934026370@nixpkgs.nixlore.dev>
In-Reply-To: <184253.rc934015604@nixpkgs.nixlore.dev>
References: <184253@nixpkgs.nixlore.dev> <184253.rc934015604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184253#discussion_r934026370
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/volumeicon/default.nix b/pkgs/tools/audio/volumeicon/default.nix
> @@ -1,24 +1,42 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ gtk3 intltool alsa-lib ];
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    intltool
> +    libtool
> +    pkg-config

Thanks a lot for the suggestion. That cleans things up even more :+1:
