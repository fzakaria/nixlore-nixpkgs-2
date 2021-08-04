From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qarte:_4.6.0_=E2=86=92_4.12.0?=
Date: Wed, 04 Aug 2021 13:44:18 +0000
Message-ID: <132321.rc682629789@nixpkgs.nixlore.dev>
In-Reply-To: <132321.patch.5af58916df9f@nixpkgs.nixlore.dev>
References: <132321@nixpkgs.nixlore.dev> <132321.patch.5af58916df9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132321#discussion_r682629789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qarte/default.nix b/pkgs/applications/video/qarte/default.nix
> @@ -3,11 +3,11 @@
>  let
>    pythonEnv = python3.withPackages (ps: with ps; [ pyqt5_with_qtmultimedia ]);
>  in mkDerivation {
> -  name = "qarte-4.6.0";
> +  name = "qarte-4.12.0";

This should be using pname + version.
