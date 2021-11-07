From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 10:26:36 +0000
Message-ID: <144949.rc744235452@nixpkgs.nixlore.dev>
In-Reply-To: <144949.rc744182008@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.rc744182008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744235452
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/twmn/default.nix b/pkgs/applications/misc/twmn/default.nix
> @@ -1,7 +1,8 @@
>  { lib, mkDerivation, fetchFromGitHub, qtbase, qtx11extras, qmake, pkg-config, boost }:
>  
>  mkDerivation {
> -  name = "twmn-git-2018-10-01";
> +  pname = "twmn-git";
> +  version = "2018-10-01";

is this really a good idea? i would call the package `twmn` or `twmn-git` and the version `2018-10-01` or `unstable-2018-10-01`. but the `git` part should ne be part of the version i think.
