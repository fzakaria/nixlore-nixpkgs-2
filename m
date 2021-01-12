From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 4.23.0 -> 5.9.0
Date: Tue, 12 Jan 2021 07:53:18 +0000
Message-ID: <109090.rc555572469@nixpkgs.nixlore.dev>
In-Reply-To: <109090.patch.bbe300a6b82b@nixpkgs.nixlore.dev>
References: <109090@nixpkgs.nixlore.dev> <109090.patch.bbe300a6b82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109090#discussion_r555572469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20753,11 +20753,7 @@ in
>  
>    calculix = callPackage ../applications/science/math/calculix {};
>  
> -  calibre-py2 = libsForQt5.callPackage ../applications/misc/calibre { pythonPackages = python2Packages; };

Do we want to add an alias for this to notify people that it got removed?
