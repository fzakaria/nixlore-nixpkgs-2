From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sun, 09 Jul 2023 11:09:08 +0000
Message-ID: <217428.rc1257461714@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1257461714
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7469,10 +7472,6 @@ with pkgs;
>  
>    zzuf = callPackage ../tools/security/zzuf { };
>  
> -  ### DEVELOPMENT / EMSCRIPTEN
> -
> -  buildEmscriptenPackage = callPackage ../development/em-modules/generic { };

This is a substantial, breaking change and should also be explained in the release notes for 23.11.
