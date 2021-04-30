From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Fri, 30 Apr 2021 01:58:55 +0000
Message-ID: <120802.rc623534652@nixpkgs.nixlore.dev>
In-Reply-To: <120802.patch.27525f6c4d2d@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.patch.27525f6c4d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r623534652
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/kid3/default.nix b/pkgs/applications/audio/kid3/default.nix
> @@ -32,28 +32,28 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/project/kid3/kid3/${version}/${pname}-${version}.tar.gz";

All the software under the KDE umbrella can be downloaded from here: https://download.kde.org/stable/
