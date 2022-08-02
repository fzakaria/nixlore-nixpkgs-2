From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Tue, 02 Aug 2022 14:05:30 +0000
Message-ID: <178442.rc935640276@nixpkgs.nixlore.dev>
In-Reply-To: <178442.rc902607743@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.rc902607743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r935640276
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fbc";
> +  version = "1.09.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/freebasic/fbc/releases/download/${version}/FreeBASIC-${version}-source-bootstrap.tar.xz";

Added a short comment about it.
