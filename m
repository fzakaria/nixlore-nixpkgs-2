From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Sun, 07 Aug 2022 08:07:38 +0000
Message-ID: <185503.rc939626033@nixpkgs.nixlore.dev>
In-Reply-To: <185503.rc939610897@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.rc939610897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r939626033
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36339,7 +36339,5 @@ with pkgs;
>  
>    mictray = callPackage ../tools/audio/mictray { };
>  
> -  swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
> -
> -  swaysettings = callPackage ../applications/misc/swaysettings { };

Mistake. Fixed.
