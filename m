From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: add identicons support
Date: Sun, 22 Dec 2024 05:11:36 +0000
Message-ID: <150487.rc1894782453@nixpkgs.nixlore.dev>
In-Reply-To: <150487.rc768010667@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev> <150487.rc768010667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487#discussion_r1894782453
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28044,6 +28044,8 @@ with pkgs;
>  
>    qxw = callPackage ../applications/editors/qxw {};
>  
> +  qt-jdenticon = libsForQt5.callPackage ../development/libraries/qt-jdenticon {};

Now it’s added to `qt6-packages.nix` instead of `all-packages.nix`
