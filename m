From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Fri, 27 May 2022 00:15:44 +0000
Message-ID: <174634.rc883178620@nixpkgs.nixlore.dev>
In-Reply-To: <174634.patch.1b4c4704ceeb@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev> <174634.patch.1b4c4704ceeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r883178620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7756,8 +7756,6 @@ in {
>  
>    pyqt-builder = callPackage ../development/python-modules/pyqt-builder { };
>  
> -  pyqt4 = callPackage ../development/python-modules/pyqt/4.x.nix { };

Please also add python aliases in python-aliases.nix.
