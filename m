From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.14_=E2=86=92_2.10.0?=
Date: Fri, 19 Aug 2022 11:30:50 +0000
Message-ID: <187204.rc950094634@nixpkgs.nixlore.dev>
In-Reply-To: <187204.rc950023239@nixpkgs.nixlore.dev>
References: <187204@nixpkgs.nixlore.dev> <187204.rc950023239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187204#discussion_r950094634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -47,8 +48,6 @@ stdenv.mkDerivation rec {
>      ./utf8-xmlErrorFuncHandler.patch
>    ];
>  
> -  strictDeps = true;

No, that still does not work.
