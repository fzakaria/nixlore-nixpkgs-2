From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: 0.5.1 -> 1.1.1
Date: Mon, 27 Dec 2021 21:45:04 +0000
Message-ID: <152092.rc775653775@nixpkgs.nixlore.dev>
In-Reply-To: <152092.rc775278673@nixpkgs.nixlore.dev>
References: <152092@nixpkgs.nixlore.dev> <152092.rc775278673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152092#discussion_r775653775
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfizz/default.nix b/pkgs/applications/audio/sfizz/default.nix
> @@ -37,18 +35,18 @@ stdenv.mkDerivation rec {
> [...]
> +    pango
>    ];
>    nativeBuildInputs = [ cmake pkg-config ];
>  
>    postPatch = ''
> -  substituteInPlace editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp \
> -    --replace '"/usr/bin/zenity' '"${gnome.zenity}/bin/zenity'
> +    substituteInPlace plugins/editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp \

I still don't get the dialog, unless I have zenity system wide.

> but the fix on this line doesn't seem correct.

Not sure what you mean by that.
