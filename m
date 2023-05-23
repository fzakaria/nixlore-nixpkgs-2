From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gst_all_1.*,python3Packages.gst-python: 1.22.2 -> 1.22.3
Date: Tue, 23 May 2023 13:51:22 +0000
Message-ID: <233102.rc1202374012@nixpkgs.nixlore.dev>
In-Reply-To: <233102.rc1202153337@nixpkgs.nixlore.dev>
References: <233102@nixpkgs.nixlore.dev> <233102.rc1202153337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233102#discussion_r1202374012
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -190,6 +190,6 @@ stdenv.mkDerivation rec {
>      '';
>      license = licenses.lgpl2Plus;
>      platforms = platforms.linux ++ platforms.darwin;

Yep, they need the cleanup for sure. I've been working on a cleanup PR and will include this change in it (it'll be a bit before I'm done though)
