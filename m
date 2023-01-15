From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: unbreak on darwin
Date: Sun, 15 Jan 2023 15:18:19 +0000
Message-ID: <210894.rc1070621105@nixpkgs.nixlore.dev>
In-Reply-To: <210894.rc1070612908@nixpkgs.nixlore.dev>
References: <210894@nixpkgs.nixlore.dev> <210894.rc1070612908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210894#discussion_r1070621105
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
>    depsBuildBuild = [ buildPackages.stdenv.cc ]; # needed for cross

Oh man, nice catch!
