From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbreak xine-lib, xine-ui and dvdstyler
Date: Thu, 10 Feb 2022 13:16:21 +0000
Message-ID: <158703.rc803663609@nixpkgs.nixlore.dev>
In-Reply-To: <158703.patch.1b37c0b43737@nixpkgs.nixlore.dev>
References: <158703@nixpkgs.nixlore.dev> <158703.patch.1b37c0b43737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158703#discussion_r803663609
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xine-lib/default.nix b/pkgs/development/libraries/xine-lib/default.nix
> @@ -33,7 +35,23 @@ stdenv.mkDerivation rec {
> [...]
> +      name = "xine-lib-ffmpeg-5.0-fix.patch";
> +      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/209ae10d59d29c13633b75aa327cf937f3ff0725/trunk/020-xine-lib-ffmpeg-5.0-fix.patch";
> +      sha256 = "15ff15bqxq1nqqazfbmfq6swrdjr2raxyq7hx6k0r61izhf0g8ld";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
> +    autoconf

Remember myself to try autoreconfHook here
