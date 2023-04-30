From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: 2.0 -> 3.0
Date: Sun, 30 Apr 2023 16:16:21 +0000
Message-ID: <229137.rc1181257316@nixpkgs.nixlore.dev>
In-Reply-To: <229137.rc1181256855@nixpkgs.nixlore.dev>
References: <229137@nixpkgs.nixlore.dev> <229137.rc1181256855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229137#discussion_r1181257316
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/tangram/default.nix b/pkgs/applications/networking/instant-messengers/tangram/default.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace src/meson.build --replace "/app/bin/blueprint-compiler" "blueprint-compiler"
> -    substituteInPlace {src/,}re.sonny.Tangram troll/gjspack/bin/gjspack \
> +    substituteInPlace src/bin.js troll/gjspack/bin/gjspack \

No, I believe this file is for development only https://github.com/sonnyp/Tangram/blob/eb563e9147df9eb759ec7b1355c3286fa7c3fd87/src/local.js#L20
