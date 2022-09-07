From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix cross compilation
Date: Wed, 07 Sep 2022 23:59:51 +0000
Message-ID: <190174.rc965391435@nixpkgs.nixlore.dev>
In-Reply-To: <190174.rc965286496@nixpkgs.nixlore.dev>
References: <190174@nixpkgs.nixlore.dev> <190174.rc965286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190174#discussion_r965391435
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -61,6 +63,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      fribidi
> +    gobject-introspection

Yeah, I think that is a Meson issue, see https://github.com/NixOS/nixpkgs/pull/177538#discussion_r896125213.
