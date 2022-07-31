From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Sun, 31 Jul 2022 21:30:42 +0000
Message-ID: <178442.rc934041805@nixpkgs.nixlore.dev>
In-Reply-To: <178442.rc902607743@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.rc902607743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r934041805
X-GitHub-Login: IvarWithoutBones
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

Might be worth adding a comment explaining that
