From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 59.0.0 -> 60.0.0
Date: Fri, 13 Aug 2021 04:39:44 +0000
Message-ID: <133688.rc688237834@nixpkgs.nixlore.dev>
In-Reply-To: <133688.patch.c2f4ce66c488@nixpkgs.nixlore.dev>
References: <133688@nixpkgs.nixlore.dev> <133688.patch.c2f4ce66c488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133688#discussion_r688237834
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -89,7 +88,7 @@ mkDerivation rec {
>      xdg-utils
>      zlib
>    ]
> -  ++ optional withGUI cmark
> +  ++ optionals withGUI [ cmark wrapQtAppsHook ]

There is already a `wrapQtAppsHook` properly added to the `nativeBuildInputs` above.
