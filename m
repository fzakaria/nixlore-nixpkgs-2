From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: 1.7.0 -> 1.7.1
Date: Mon, 29 Aug 2022 20:22:55 +0000
Message-ID: <188827.rc957762997@nixpkgs.nixlore.dev>
In-Reply-To: <188827.patch.d290e698fae4@nixpkgs.nixlore.dev>
References: <188827@nixpkgs.nixlore.dev> <188827.patch.d290e698fae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188827#discussion_r957762997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
> @@ -11,18 +18,13 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ ncurses readline ];
> -  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ncurses readline];
> +  nativeBuildInputs = [autoreconfHook];
>  
>    patches = [
>      ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
