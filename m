From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defaultGemConfig.pg_query: 2.0.1 -> 2.0.2
Date: Sat, 03 Apr 2021 00:41:49 +0000
Message-ID: <118296.rc606539346@nixpkgs.nixlore.dev>
In-Reply-To: <118296.rc606271012@nixpkgs.nixlore.dev>
References: <118296@nixpkgs.nixlore.dev> <118296.rc606271012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118296#discussion_r606539346
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -211,12 +211,12 @@ in
> [...]
> -  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.0.1") {
> +  pg_query = attrs: lib.optionalAttrs (attrs.version == "2.0.2") {
>      dontBuild = false;
>      postPatch = ''
>        sed -i "s;'https://codeload.github.com.*';'${fetchurl {
> -        url = "https://codeload.github.com/lfittl/libpg_query/tar.gz/13-2.0.0";
> -        sha256 = "0ghk0dlmrn634p3zjr41fy4ipgw8i44f67a4l8cspqg0395m3rp5";
> +        url = "https://codeload.github.com/lfittl/libpg_query/tar.gz/13-2.0.2";

So did I, the first time I saw it! :-)

Thanks for merging.
