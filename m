From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Sun, 21 Mar 2021 00:48:24 +0000
Message-ID: <117081.rc598201090@nixpkgs.nixlore.dev>
In-Reply-To: <117081.patch.619102f411b4@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev> <117081.patch.619102f411b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#discussion_r598201090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/baobab/default.nix b/pkgs/desktops/gnome-3/core/baobab/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  version = "40.0";
>  in stdenv.mkDerivation rec {
>    name = "${pname}-${version}";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
> -    sha256 = "0ac3fbl15l836yvgw724q4whbkws9v4b6l2xy6bnp0b0g0a6i104";
> +    sha256 = "0000000000000000000000000000000000000000000000000000000000000000";

You missed that hash.
