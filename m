From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aitrack: init at 0.6.5
Date: Sat, 20 Aug 2022 22:47:19 +0000
Message-ID: <187286.rc950750914@nixpkgs.nixlore.dev>
In-Reply-To: <187286.patch.7059a8ee8fd5@nixpkgs.nixlore.dev>
References: <187286@nixpkgs.nixlore.dev> <187286.patch.7059a8ee8fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187286#discussion_r950750914
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36512,4 +36512,6 @@ with pkgs;
>    swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
>  
>    swaysettings = callPackage ../applications/misc/swaysettings { };
> +
> +  aitrack = callPackage ../applications/misc/aitrack { };

Since it is seems to be a QT app, it might be better to use libsForQt5.callPackage and replace and remove libsForQt5 in the package itself
