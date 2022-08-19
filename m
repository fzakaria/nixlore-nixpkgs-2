From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.14_=E2=86=92_2.10.0?=
Date: Fri, 19 Aug 2022 09:56:00 +0000
Message-ID: <187204.rc950023239@nixpkgs.nixlore.dev>
In-Reply-To: <187204.patch.b1f6c0325851@nixpkgs.nixlore.dev>
References: <187204@nixpkgs.nixlore.dev> <187204.patch.b1f6c0325851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187204#discussion_r950023239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -47,8 +48,6 @@ stdenv.mkDerivation rec {
>      ./utf8-xmlErrorFuncHandler.patch
>    ];
>  
> -  strictDeps = true;

Maybe this can now be added back? Also maybe it looks for the python in nativeBuildInputs?
