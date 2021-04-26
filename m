From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg_2: mark as insecure
Date: Mon, 26 Apr 2021 07:45:02 +0000
Message-ID: <120582.rc620048801@nixpkgs.nixlore.dev>
In-Reply-To: <120582.rc619905459@nixpkgs.nixlore.dev>
References: <120582@nixpkgs.nixlore.dev> <120582.rc619905459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120582#discussion_r620048801
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24092,11 +24092,6 @@ in
>  
>    kile = libsForQt5.callPackage ../applications/editors/kile { };
>  
> -  kino = callPackage ../applications/video/kino {

indeed
