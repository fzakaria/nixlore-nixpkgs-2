From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowCentaur: init at 1.4.0
Date: Wed, 08 Dec 2021 12:27:59 +0000
Message-ID: <136761.rc764821164@nixpkgs.nixlore.dev>
In-Reply-To: <136761.rc712445140@nixpkgs.nixlore.dev>
References: <136761@nixpkgs.nixlore.dev> <136761.rc712445140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136761#discussion_r764821164
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowCentaur/default.nix b/pkgs/applications/audio/ChowCentaur/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, cairo, libxkbcommon, xcbutilcursor, xcbutilkeysyms, xcbutil, libXrandr, libXinerama, libXcursor, alsa-lib, libjack2 ,lv2, gcc-unwrapped
> +}:

I ran nixfmt on my PR and it changed the buildInputs to this format (one line per input), but it didn't change the above lines.
Should I change it anyway?
If yes, can nixfmt be improved so it does this?
