From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sun, 15 Nov 2020 09:27:36 +0000
Message-ID: <89793.rc523732488@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.b06340567e90@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.b06340567e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r523732488
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblangtag/default.nix b/pkgs/development/libraries/liblangtag/default.nix
> @@ -39,12 +39,12 @@ stdenv.mkDerivation rec {
>      unzip ];
>    nativeBuildInputs = [ autoreconfHook gtk-doc gettext pkgconfig ];
>  
> -  meta = {
> +  meta = with stdenv.lib; {

please avoid making these kind of style changes, because they're typically personal.
