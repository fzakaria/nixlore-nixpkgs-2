From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphia: 2.2 -> 3.0
Date: Sat, 09 Jul 2022 11:34:26 +0000
Message-ID: <180745.rc917257658@nixpkgs.nixlore.dev>
In-Reply-To: <180745.patch.e6bac2b1d8ac@nixpkgs.nixlore.dev>
References: <180745@nixpkgs.nixlore.dev> <180745.patch.e6bac2b1d8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180745#discussion_r917257658
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/graphia/default.nix b/pkgs/applications/science/misc/graphia/default.nix
> @@ -1,22 +1,39 @@
> -{ stdenv, lib, cmake, fetchFromGitHub
> -, wrapQtAppsHook, qtbase, qtquickcontrols2, qtgraphicaleffects
> +# Using gcc 10 because this fails to build with gcc 11

This comment should be in `all-packages.nix`.
