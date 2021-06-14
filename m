From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-csi: init at 3.3.1
Date: Mon, 14 Jun 2021 08:28:06 +0000
Message-ID: <123472.rc650744643@nixpkgs.nixlore.dev>
In-Reply-To: <123472.rc648264617@nixpkgs.nixlore.dev>
References: <123472@nixpkgs.nixlore.dev> <123472.rc648264617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123472#discussion_r650744643
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph-csi/default.nix b/pkgs/tools/filesystems/ceph-csi/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, go, ceph, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec{

At the time of submitting the PR, the go.mod/sum of the project seemed broken. I already tried using buildGoModule and gomod2nix but both failed to build the project. Since the Makefiles just worked out of the box, I didn't want to spend more time on debugging the project gomod.
