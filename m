From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Sat, 17 Dec 2022 23:03:14 +0000
Message-ID: <206580.rc1051494931@nixpkgs.nixlore.dev>
In-Reply-To: <206580.rc1051442110@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev> <206580.rc1051442110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#discussion_r1051494931
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      qmake
>      removeReferencesTo
> -    wrapQtAppsHook

nah i mean run that command and if the program doesn't work properly then some impurities are coming from your environment
