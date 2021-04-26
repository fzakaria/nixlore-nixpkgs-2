From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg_2: mark as insecure
Date: Mon, 26 Apr 2021 00:20:46 +0000
Message-ID: <120582.rc619905459@nixpkgs.nixlore.dev>
In-Reply-To: <120582.patch.ed42bcb6ff8c@nixpkgs.nixlore.dev>
References: <120582@nixpkgs.nixlore.dev> <120582.patch.ed42bcb6ff8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120582#discussion_r619905459
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24092,11 +24092,6 @@ in
>  
>    kile = libsForQt5.callPackage ../applications/editors/kile { };
>  
> -  kino = callPackage ../applications/video/kino {

You seem to have forgotten to actually delete this folder?
