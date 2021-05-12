From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmakeWithQt4Gui: drop
Date: Wed, 12 May 2021 11:47:48 +0000
Message-ID: <122696.rc630967610@nixpkgs.nixlore.dev>
In-Reply-To: <122696.patch.02f013b8a484@nixpkgs.nixlore.dev>
References: <122696@nixpkgs.nixlore.dev> <122696.patch.02f013b8a484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122696#discussion_r630967610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12762,7 +12762,6 @@ in
>    cmakeCurses = cmake.override { useNcurses = true; };
>  
>    cmakeWithGui = cmakeCurses.override { withQt5 = true; };
> -  cmakeWithQt4Gui = cmakeCurses.override { useQt4 = true; };

Missing an entry to aliases.nix.
