From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: fix cmake config install path for headers
Date: Sat, 03 Jun 2023 23:12:49 +0000
Message-ID: <235850.rc1215923569@nixpkgs.nixlore.dev>
In-Reply-To: <235850.patch.308908c48352@nixpkgs.nixlore.dev>
References: <235850@nixpkgs.nixlore.dev> <235850.patch.308908c48352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235850#discussion_r1215923569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  patches = [ ./fix-cmake-header-path.diff ];

Could you consider opening a pull request upstream and adding comment with a link? You can refer to  https://github.com/jtojnar/cmake-snips#assuming-cmake_install_dir-is-relative-path for explanation.
