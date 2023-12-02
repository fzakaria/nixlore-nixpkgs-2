From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libcdr:_0.1.6_=E2=86=92_0.1.7,_fix_cross-compil?= =?utf-8?q?ation?=
Date: Sat, 02 Dec 2023 19:07:58 +0000
Message-ID: <188954.rc1412855214@nixpkgs.nixlore.dev>
In-Reply-To: <188954.patch.79944c7aff43@nixpkgs.nixlore.dev>
References: <188954@nixpkgs.nixlore.dev> <188954.patch.79944c7aff43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188954#discussion_r1412855214
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsf/default.nix b/pkgs/development/libraries/libgsf/default.nix
> @@ -21,12 +23,26 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  src = fetchurl {
> -    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "bmwg0HeDOQadWDwNY3WdKX6BfqENDYl+u+ll8W4ujlI=";
> +  src = fetchFromGitLab {

Why switch the source?
