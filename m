From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debugedit-unstable: init at e04296ddf / 2021-07-05
Date: Sat, 17 Jul 2021 14:00:46 +0000
Message-ID: <130419.rc671701051@nixpkgs.nixlore.dev>
In-Reply-To: <130419.patch.ed443e2213ee@nixpkgs.nixlore.dev>
References: <130419@nixpkgs.nixlore.dev> <130419.patch.ed443e2213ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130419#discussion_r671701051
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/debugedit/default.nix b/pkgs/development/tools/misc/debugedit/default.nix
> @@ -0,0 +1,30 @@
> +#TODO@deliciouslytyped The tool seems to unnecessarily force mutable access for the debugedit `-l` feature
> +{fetchgit, lib, stdenv, autoreconfHook, pkg-config, elfutils, help2man, util-linux}:
> +stdenv.mkDerivation {
> +  name = "debugedit";
> +  version = "unstable-2021-07-05";

There was a release in june: https://sourceware.org/git/?p=debugedit.git;a=tag;h=97ee9665f8d401d52340845749728ebb7c482a79

any reason to use current master?
