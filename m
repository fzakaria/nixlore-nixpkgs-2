From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome.zenity: relax meta.platforms
Date: Fri, 09 Dec 2022 09:08:39 +0000
Message-ID: <205247.rc1044233369@nixpkgs.nixlore.dev>
In-Reply-To: <205247.patch.2aedc956a6b5@nixpkgs.nixlore.dev>
References: <205247@nixpkgs.nixlore.dev> <205247.patch.2aedc956a6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205247#discussion_r1044233369
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/nfd/default.nix b/pkgs/development/lua-modules/nfd/default.nix
> @@ -36,6 +36,7 @@ buildLuarocksPackage {
>        "A tiny, neat lua library that portably invokes native file open and save dialogs.";
>      homepage = "https://github.com/Alloyed/nativefiledialog/tree/master/lua";
>      license = lib.licenses.zlib;
> +    broken = stdenv.isDarwin; # builds need work

Here too.
