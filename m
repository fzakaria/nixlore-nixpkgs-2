From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Sat, 17 Dec 2022 21:26:36 +0000
Message-ID: <206580.rc1051486044@nixpkgs.nixlore.dev>
In-Reply-To: <206580.rc1051442110@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev> <206580.rc1051442110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#discussion_r1051486044
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      qmake
>      removeReferencesTo
> -    wrapQtAppsHook

I don't quite understand..Shall I add a `--prefix XDG_DATA_DIRS=calibre` to `wrapProgram`? What would be the use for it?
