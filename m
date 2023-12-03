From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libcdr:_0.1.6_=E2=86=92_0.1.7,_fix_cross-compil?= =?utf-8?q?ation?=
Date: Sun, 03 Dec 2023 07:34:08 +0000
Message-ID: <188954.rc1413018300@nixpkgs.nixlore.dev>
In-Reply-To: <188954.rc1412855214@nixpkgs.nixlore.dev>
References: <188954@nixpkgs.nixlore.dev> <188954.rc1412855214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188954#discussion_r1413018300
X-GitHub-Login: sikmir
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

Oh, I don't remember already what was the reason, maybe tarball was not available, something wrong with it?
