From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: use llvmPackages_latest
Date: Sun, 14 Feb 2021 21:27:15 +0000
Message-ID: <113154.rc575867016@nixpkgs.nixlore.dev>
In-Reply-To: <113154.patch.4c521db1f90e@nixpkgs.nixlore.dev>
References: <113154@nixpkgs.nixlore.dev> <113154.patch.4c521db1f90e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113154#discussion_r575867016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12026,8 +12026,7 @@ in
>    cpplint = callPackage ../development/tools/analysis/cpplint { };
>  
>    ccls = callPackage ../development/tools/misc/ccls {
> -    llvmPackages = llvmPackages_8;
> -    stdenv = llvmPackages_8.stdenv;

This was done to fix the build on macOS: https://github.com/NixOS/nixpkgs/pull/56673/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R8582
Did we update clang in the meantime?
