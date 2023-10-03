From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mml: init at 1.0.0
Date: Tue, 03 Oct 2023 09:46:06 +0000
Message-ID: <258758.rc1343824451@nixpkgs.nixlore.dev>
In-Reply-To: <258758.rc1343736708@nixpkgs.nixlore.dev>
References: <258758@nixpkgs.nixlore.dev> <258758.rc1343736708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258758#discussion_r1343824451
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32701,6 +32701,8 @@ with pkgs;
>  
>    meerk40t-camera = callPackage ../applications/misc/meerk40t/camera.nix { };
>  
> +  mml = callPackage ../tools/text/mml { };

> Sorry if the question sounds stupid

It doesn't!

You can read more here https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories

Basically, by adding it as `pkgs/by-name/mm/mml/package.nix` you don't have to put it in top-level
