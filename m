From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome-builder:_42.0_=E2=86=92_42.1?=
Date: Thu, 21 Apr 2022 14:44:16 +0000
Message-ID: <169588.rc855267751@nixpkgs.nixlore.dev>
In-Reply-To: <169588.patch.2dc4427d358e@nixpkgs.nixlore.dev>
References: <169588@nixpkgs.nixlore.dev> <169588.patch.2dc4427d358e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169588#discussion_r855267751
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -115,8 +106,6 @@ stdenv.mkDerivation rec {
>      "-Dnetwork_tests=false"
>    ];
>  
> -  # Some tests fail due to being unable to find the Vte typelib, and I don't
> -  # understand why. Somebody should look into fixing this.
>    doCheck = true;

The test is enabled in https://github.com/NixOS/nixpkgs/commit/d206f597b6c87e24bfae30ab5e14e2ee7e0da5cf. Is the comment still applies?
