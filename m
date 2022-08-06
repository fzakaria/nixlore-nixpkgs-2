From: "Creator54" <Creator54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instaloader: init at 4.9.2
Date: Sat, 06 Aug 2022 14:01:26 +0000
Message-ID: <180851.rc939532072@nixpkgs.nixlore.dev>
In-Reply-To: <180851.rc939042183@nixpkgs.nixlore.dev>
References: <180851@nixpkgs.nixlore.dev> <180851.rc939042183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180851#discussion_r939532072
X-GitHub-Login: Creator54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32273,6 +32273,8 @@ with pkgs;
>  
>    ideogram = callPackage ../applications/graphics/ideogram { };
>  
> +  instaloader = with python3Packages; toPythonApplication instaloader;

getting this if I apply both changes.
```bash
$ nix-shell -I nixpkgs=/home/creator54/nixpkgs -p instaloader

error: Function called without required argument "buildPythonPackage" at /home/creator54/nixpkgs/pkgs/tools/misc/instaloader/default.nix:2
(use '--show-trace' to show detailed location information)
```
