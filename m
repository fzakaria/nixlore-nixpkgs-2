From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokosscreenNG: Init at 3.0.5
Date: Wed, 02 Sep 2020 07:50:49 +0000
Message-ID: <96297.rc481849679@nixpkgs.nixlore.dev>
In-Reply-To: <96297.rc481835698@nixpkgs.nixlore.dev>
References: <96297@nixpkgs.nixlore.dev> <96297.rc481835698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96297#discussion_r481849679
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27215,6 +27215,10 @@ in
>  
>    vokoscreen = libsForQt5.callPackage ../applications/video/vokoscreen { };
>  
> +  vokoscreen-ng = libsForQt5.callPackage ../applications/video/vokoscreen-ng {

All of them should be lower case, and the commit message and PR title should refer to the attribute name which is lower case.
