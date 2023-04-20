From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-wlr: 0.6.0 -> 0.7.0
Date: Thu, 20 Apr 2023 13:36:11 +0000
Message-ID: <227264.rc1172602925@nixpkgs.nixlore.dev>
In-Reply-To: <227264.patch.0e3fd546c7f0@nixpkgs.nixlore.dev>
References: <227264@nixpkgs.nixlore.dev> <227264.patch.0e3fd546c7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227264#discussion_r1172602925
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix b/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix
> @@ -21,22 +21,15 @@
> [...]
>  
> -  # scdoc: mark as build-time dependency
> -  # https://github.com/emersion/xdg-desktop-portal-wlr/pull/248
> -  patches = [(fetchpatch {
> -    url = "https://github.com/emersion/xdg-desktop-portal-wlr/commit/92ccd62428082ba855e359e83730c4370cd1aac7.patch";
> -    hash = "sha256-mU1whfp7BoSylaS3y+YwfABImZFOeuItSXCon0C7u20=";
> -  })];
> -

This patch was included with the 0.7.0 release
