From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 16:12:44 +0000
Message-ID: <199709.rc1014654892@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014654892
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/gnome-console/default.nix b/pkgs/applications/terminal-emulators/gnome-console/default.nix
> @@ -24,11 +24,11 @@
>  stdenv.mkDerivation rec {
>    pname = "gnome-console";
>    # Do not upgrade until https://gitlab.gnome.org/GNOME/vte/-/issues/2584 is resolved!

Note to self: exclude
