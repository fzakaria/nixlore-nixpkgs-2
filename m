From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pizarra: init at 1.7.3
Date: Sun, 11 Sep 2022 07:18:16 +0000
Message-ID: <190190.rc967773973@nixpkgs.nixlore.dev>
In-Reply-To: <190190.rc967684799@nixpkgs.nixlore.dev>
References: <190190@nixpkgs.nixlore.dev> <190190.rc967684799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190190#discussion_r967773973
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36901,4 +36901,6 @@ with pkgs;
>    swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
>  
>    swaysettings = callPackage ../applications/misc/swaysettings { };
> +
> +  pizarra = callPackage ../applications/graphics/pizarra { };

What would the fitting category be?
I thought it was a graphics application, and that's why I put it there.
