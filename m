From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: add identicons support
Date: Mon, 13 Dec 2021 18:22:03 +0000
Message-ID: <150487.rc768010667@nixpkgs.nixlore.dev>
In-Reply-To: <150487.r830599214@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev> <150487.r830599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487#discussion_r768010667
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28044,6 +28044,8 @@ with pkgs;
>  
>    qxw = callPackage ../applications/editors/qxw {};
>  
> +  qt-jdenticon = libsForQt5.callPackage ../development/libraries/qt-jdenticon {};

This is a library hence it should be inside `qt5-packages.nix`.
