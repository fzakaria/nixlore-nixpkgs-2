From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aitrack: init at 0.6.5
Date: Sun, 21 Aug 2022 06:24:20 +0000
Message-ID: <187286.rc950793745@nixpkgs.nixlore.dev>
In-Reply-To: <187286.rc950750914@nixpkgs.nixlore.dev>
References: <187286@nixpkgs.nixlore.dev> <187286.rc950750914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187286#discussion_r950793745
X-GitHub-Login: ck3d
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

thanks for the feedback. I updated the commit accordingly.
