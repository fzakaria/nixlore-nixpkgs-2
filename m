From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 17:26:49 +0000
Message-ID: <206421.rc1050992372@nixpkgs.nixlore.dev>
In-Reply-To: <206421.patch.ce1fd653e3e0@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.patch.ce1fd653e3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1050992372
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
> @@ -3,17 +3,13 @@
>  , fetchFromGitHub
>  , fetchurl
>  , rocmUpdateScript
> -, pkg-config
> +, pkgconfig

nixpkgs prefers `pkg-config` over its alias `pkgconfig`.
