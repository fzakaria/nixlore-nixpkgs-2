From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo: init at 0.6
Date: Mon, 27 Dec 2021 15:12:31 +0000
Message-ID: <150981.rc775537684@nixpkgs.nixlore.dev>
In-Reply-To: <150981.rc775285376@nixpkgs.nixlore.dev>
References: <150981@nixpkgs.nixlore.dev> <150981.rc775285376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150981#discussion_r775537684
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/neo/default.nix b/pkgs/applications/misc/neo/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "neo";
> +  version = "0.6";
> +
> +  src = fetchurl {

@IvarWithoutBones we could, although using `git` repository as source means adding a dependency on autotools which we don't need with a release tarball. Let me know if this argument is not good enough, and I'll revise it.
