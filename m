From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: 3.71.16 -> 3.80.17
Date: Thu, 12 Oct 2023 03:17:55 +0000
Message-ID: <259636.rc1356010149@nixpkgs.nixlore.dev>
In-Reply-To: <259636.patch.92409f5c22f9@nixpkgs.nixlore.dev>
References: <259636@nixpkgs.nixlore.dev> <259636.patch.92409f5c22f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259636#discussion_r1356010149
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
> @@ -1,11 +1,21 @@
> [...]
>    pname = "beeper";
> -  version = "3.71.16";
> +  version = "3.80.17";
>    name = "${pname}-${version}";
>    src = fetchurl {
> -    url = "https://download.todesktop.com/2003241lzgn20jd/beeper-${version}.AppImage";
> -    hash = "sha256-Ho5zFmhNzkOmzo/btV+qZfP2GGx5XvV/1JncEKlH4vc=";
> +    url = "https://download.todesktop.com/2003241lzgn20jd/beeper-3.80.17-build-231010czwkkgnej.AppImage";

So strange they changed this but oh well. I also tried using the direct URL mentioned [here](https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1730304937) but that doesn't seem to be working either..
