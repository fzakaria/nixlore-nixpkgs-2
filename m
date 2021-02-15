From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Mon, 15 Feb 2021 22:44:48 +0000
Message-ID: <113230.rc576457368@nixpkgs.nixlore.dev>
In-Reply-To: <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576457368
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.4.nix b/pkgs/development/compilers/go/1.4.nix
> @@ -1,93 +0,0 @@
> [...]
> -    LOADER="$(find ${lib.getLib libc}/lib -name ld-linux\* | head -n 1)"
> -
> -    # Replace references to the loader
> -    find src/cmd -name asm.c -exec sed -i "s,/lib/ld-linux.*\.so\.[0-9],$LOADER," {} \;
> -  '';
> -
> -  patches = [
> -    ./remove-tools-1.4.patch

This file can be removed.
