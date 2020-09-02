From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokosscreenNG: Init at 3.0.5
Date: Wed, 02 Sep 2020 09:35:13 +0000
Message-ID: <96297.rc481936552@nixpkgs.nixlore.dev>
In-Reply-To: <96297.rc481835698@nixpkgs.nixlore.dev>
References: <96297@nixpkgs.nixlore.dev> <96297.rc481835698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96297#discussion_r481936552
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27215,6 +27215,10 @@ in
>  
>    vokoscreen = libsForQt5.callPackage ../applications/video/vokoscreen { };
>  
> +  vokoscreen-ng = libsForQt5.callPackage ../applications/video/vokoscreen-ng {

Pname is matching the repo name on github. Attribute name is in snake case to follow the convention. But if the convention is to have the pname matching the attribute name, I can make everything snake case : commit message, attribute name and pname.
