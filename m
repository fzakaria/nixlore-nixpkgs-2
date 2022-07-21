From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxx-rs: init at 1.0.72
Date: Thu, 21 Jul 2022 15:22:33 +0000
Message-ID: <181339.rc926818231@nixpkgs.nixlore.dev>
In-Reply-To: <181339.patch.34e761962bae@nixpkgs.nixlore.dev>
References: <181339@nixpkgs.nixlore.dev> <181339.patch.34e761962bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181339#discussion_r926818231
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35963,4 +35963,6 @@ with pkgs;
>    swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
>  
>    swaysettings = callPackage ../applications/misc/swaysettings { };
> +
> +  cxx-rs = callPackage ../development/libraries/cxx-rs { };

The list is somewhat alphabetical, maybe try to keep it that way.
