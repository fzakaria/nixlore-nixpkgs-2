From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qjson: qt4 -> qt5, clementine: build without qt4 & remove libechonest
Date: Thu, 26 May 2022 15:00:54 +0000
Message-ID: <174646.rc882771939@nixpkgs.nixlore.dev>
In-Reply-To: <174646.rc882739812@nixpkgs.nixlore.dev>
References: <174646@nixpkgs.nixlore.dev> <174646.rc882739812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174646#discussion_r882771939
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20159,7 +20157,7 @@ with pkgs;
>  
>    qimageblitz = callPackage ../development/libraries/qimageblitz {};
>  
> -  qjson = callPackage ../development/libraries/qjson { };
> +  qjson = libsForQt5.callPackage ../development/libraries/qjson { };

I'll move it. I think I can't allow updates, because the PR isn't from a personal repo. As in, github doesn't allow me to.
