From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Wed, 06 Apr 2022 10:08:57 +0000
Message-ID: <152273.rc843754384@nixpkgs.nixlore.dev>
In-Reply-To: <152273.rc842572161@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.rc842572161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r843754384
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -166,16 +169,31 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = with lib; {
>      description = "Sound editor with graphical UI";
> -    homepage = "https://www.audacityteam.org/";
> -    license = licenses.gpl2Plus;
> +    homepage = "https://www.audacityteam.org";
> +    changelog = "https://github.com/audacity/audacity/releases";
> +    license = with licenses; [ gpl2Plus gpl3 cc-by-30 ];

I meant the about page in the application but since the quote mentions both the website and the application about page I'd guess they haven't had permission from all contributors yet or just haven't updated the website??

> Once we have permission from all contributors of active code, we will update the license text on the website and in Audacity's About dialog to say that the binaries are released under GPLv3.
https://github.com/audacity/audacity/discussions/2142
