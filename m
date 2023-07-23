From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace -DCMAKE_BUILD_TYPE in cmakeFlags with cmakeBuildType
Date: Sun, 23 Jul 2023 21:42:33 +0000
Message-ID: <244391.rc1271561606@nixpkgs.nixlore.dev>
In-Reply-To: <244391.rc1269651207@nixpkgs.nixlore.dev>
References: <244391@nixpkgs.nixlore.dev> <244391.rc1269651207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244391#discussion_r1271561606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phonon/backends/gstreamer.nix b/pkgs/development/libraries/phonon/backends/gstreamer.nix
> @@ -7,14 +7,6 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = with lib; {
> -    homepage = "https://phonon.kde.org/";
> -    description = "GStreamer backend for Phonon";
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ ttuegel ];
> -    license = licenses.lgpl21;
> -  };
> -

moved to #245102
