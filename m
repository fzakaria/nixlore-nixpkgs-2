From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.0.6 -> 1.1.2
Date: Fri, 04 Jun 2021 09:42:30 +0000
Message-ID: <125606.rc645438682@nixpkgs.nixlore.dev>
In-Reply-To: <125606.rc645416052@nixpkgs.nixlore.dev>
References: <125606@nixpkgs.nixlore.dev> <125606.rc645416052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125606#discussion_r645438682
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/opencc/default.nix b/pkgs/tools/text/opencc/default.nix
> @@ -20,9 +20,6 @@ stdenv.mkDerivation rec {
>      export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH''${DYLD_LIBRARY_PATH:+:}$(pwd)/src
>    '';
>  
> -  # Parallel building occasionaly fails with: Error copying file "/tmp/nix-build-opencc-1.0.5.drv-0/OpenCC-ver.1.0.5/build/src/libopencc.so.1.0.0" to "/tmp/nix-build-opencc-1.0.5.drv-0/OpenCC-ver.1.0.5/build/src/tools".

It sees to have been fixed. BYVoid/OpenCC#322
