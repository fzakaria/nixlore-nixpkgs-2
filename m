From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: fix cmake config install path for headers
Date: Mon, 26 Jun 2023 22:13:08 +0000
Message-ID: <235850.rc1242869285@nixpkgs.nixlore.dev>
In-Reply-To: <235850.rc1215923569@nixpkgs.nixlore.dev>
References: <235850@nixpkgs.nixlore.dev> <235850.rc1215923569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235850#discussion_r1242869285
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  patches = [ ./fix-cmake-header-path.diff ];

@notalltim can you add the suggestion so we can get this merged?
