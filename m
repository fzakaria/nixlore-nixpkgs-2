From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: 2.4.0 -> 2.4.1
Date: Sun, 14 Nov 2021 04:08:44 +0000
Message-ID: <145812.rc748795108@nixpkgs.nixlore.dev>
In-Reply-To: <145812.rc748778227@nixpkgs.nixlore.dev>
References: <145812@nixpkgs.nixlore.dev> <145812.rc748778227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145812#discussion_r748795108
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
> @@ -1,16 +1,5 @@
> [...]
> -, nixfmt
> -, nix
> -, coreutils
> -, gnused
> -, disableRemoteLogging ? true
> -}:
> +{ lib, stdenv, fetchurl, jre, writeScript, common-updater-scripts, git, nixfmt
> +, nix, coreutils, gnused, disableRemoteLogging ? true }:

Well, this seems kinda unfortunate :(.
