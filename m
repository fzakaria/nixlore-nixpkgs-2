From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: fix build inputs, format
Date: Sun, 04 Jun 2023 22:24:14 +0000
Message-ID: <235439.rc1217212741@nixpkgs.nixlore.dev>
In-Reply-To: <235439.rc1213640173@nixpkgs.nixlore.dev>
References: <235439@nixpkgs.nixlore.dev> <235439.rc1213640173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235439#discussion_r1217212741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -1,11 +1,9 @@
>  { lib, mkDerivation, fetchFromGitHub, qtbase, qtwebengine, qtwebkit, qmake, minizinc }:
> +
>  mkDerivation rec {

could be done, maybe
