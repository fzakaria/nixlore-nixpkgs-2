From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: 0.5.1 -> 1.1.1
Date: Tue, 28 Dec 2021 08:53:45 +0000
Message-ID: <152092.rc775795333@nixpkgs.nixlore.dev>
In-Reply-To: <152092.rc775278673@nixpkgs.nixlore.dev>
References: <152092@nixpkgs.nixlore.dev> <152092.rc775278673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152092#discussion_r775795333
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

I'm sorry; I thought I had tried the correct binary, built from this branch, but it seems like I didn't.
When I tried again just now, everything works.
