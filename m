From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix cross compilation
Date: Thu, 08 Sep 2022 19:12:20 +0000
Message-ID: <190174.rc966331783@nixpkgs.nixlore.dev>
In-Reply-To: <190174.rc965286496@nixpkgs.nixlore.dev>
References: <190174@nixpkgs.nixlore.dev> <190174.rc965286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190174#discussion_r966331783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -61,6 +63,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      fribidi
> +    gobject-introspection

What do you suggest to fix this? Does this need to be fixed by meson?
