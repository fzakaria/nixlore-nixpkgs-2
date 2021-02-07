From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: build with cmake and fix license
Date: Sun, 07 Feb 2021 15:44:45 +0000
Message-ID: <112307.rc571636515@nixpkgs.nixlore.dev>
In-Reply-To: <112307.patch.4847165a2d12@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev> <112307.patch.4847165a2d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307#discussion_r571636515
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -27,20 +17,34 @@ stdenv.mkDerivation {
> [...]
> +
> +  fltk14 = generic rec {
> +    version = "1.4.x-r13121";
> +    src = fetchurl {
> +      url = "https://www.fltk.org/pub/fltk/snapshots/fltk-${version}.tar.gz";
> +      sha256 = "1v8wxvxcbk99i82x2v5fpqg5vj8n7g8a38g30ry7nzcjn5sf3r63";
> +    };
> +    #preConfigure = "make clean";

Can be removed
