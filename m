From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] remove some packages that were marked as broken over two years ago
Date: Sun, 03 Apr 2022 15:15:39 +0000
Message-ID: <167027.rc841237071@nixpkgs.nixlore.dev>
In-Reply-To: <167027.rc841228407@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev> <167027.rc841228407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027#discussion_r841237071
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24376,8 +24376,6 @@ with pkgs;
>  
>    quattrocento-sans = callPackage ../data/fonts/quattrocento-sans {};
>  
> -  r3rs = callPackage ../data/documentation/rnrs/r3rs.nix { };

oops, fixed. The initial set of these changes was performed in an automated way.
I'd maybe like to put the script into nixpkgs eventually, so this could be automated periodically (e.g. before each release).
