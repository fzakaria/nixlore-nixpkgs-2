From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: forward prePatch, postPatch and postBuild to vendoring
Date: Sat, 25 Mar 2023 15:09:31 +0000
Message-ID: <212800.c1483847341@nixpkgs.nixlore.dev>
In-Reply-To: <212800@nixpkgs.nixlore.dev>
References: <212800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212800#issuecomment-1483847341
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this also causes issues with tinygo: 

https://github.com/NixOS/nixpkgs/blob/9d7912fff3b7992a2d5649698973d15af4a2991a/pkgs/development/compilers/tinygo/default.nix#L78
https://github.com/NixOS/nixpkgs/blob/9d7912fff3b7992a2d5649698973d15af4a2991a/pkgs/development/compilers/tinygo/default.nix#L120
