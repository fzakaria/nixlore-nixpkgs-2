From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix cross compilation
Date: Thu, 08 Sep 2022 20:50:30 +0000
Message-ID: <190174.rc966408206@nixpkgs.nixlore.dev>
In-Reply-To: <190174.rc965286496@nixpkgs.nixlore.dev>
References: <190174@nixpkgs.nixlore.dev> <190174.rc965286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190174#discussion_r966408206
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -61,6 +63,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      fribidi
> +    gobject-introspection

Will be unnecessary after https://github.com/NixOS/nixpkgs/pull/189215 is in master
