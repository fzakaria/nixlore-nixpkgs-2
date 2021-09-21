From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk2:_2.24.32_=E2=86=92_2.24.33?=
Date: Tue, 21 Sep 2021 14:04:16 +0000
Message-ID: <138797.rc713075443@nixpkgs.nixlore.dev>
In-Reply-To: <138797.rc713074196@nixpkgs.nixlore.dev>
References: <138797@nixpkgs.nixlore.dev> <138797.rc713074196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138797#discussion_r713075443
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
> @@ -21,11 +21,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "gtk+";
> -  version = "2.24.32";
> +  version = "2.24.33";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gtk+/2.24/${pname}-${version}.tar.xz";

This is the final release so I would not really bother.
