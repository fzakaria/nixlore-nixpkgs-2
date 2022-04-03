From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] remove some packages that were marked as broken over two years ago
Date: Sun, 03 Apr 2022 14:09:59 +0000
Message-ID: <167027.rc841228407@nixpkgs.nixlore.dev>
In-Reply-To: <167027.patch.2be6396776a4@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev> <167027.patch.2be6396776a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027#discussion_r841228407
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24376,8 +24376,6 @@ with pkgs;
>  
>    quattrocento-sans = callPackage ../data/fonts/quattrocento-sans {};
>  
> -  r3rs = callPackage ../data/documentation/rnrs/r3rs.nix { };

Doesn't match the removed file.
