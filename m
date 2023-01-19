From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: 1.3.2 -> 2.0
Date: Thu, 19 Jan 2023 07:00:08 +0000
Message-ID: <211431.rc1080871736@nixpkgs.nixlore.dev>
In-Reply-To: <211431.rc1080718261@nixpkgs.nixlore.dev>
References: <211431@nixpkgs.nixlore.dev> <211431.rc1080718261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211431#discussion_r1080871736
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/tangram/default.nix b/pkgs/applications/networking/instant-messengers/tangram/default.nix
> @@ -27,15 +45,35 @@ stdenv.mkDerivation rec {
>      ninja
>      pkg-config
>      python3
> +    blueprint-compiler
>      wrapGAppsHook

wrapGApp is used in postFixup. However I think this can be dropped by moving the sed to preFixup.
