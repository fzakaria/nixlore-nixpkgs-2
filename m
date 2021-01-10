From: "servalcatty" <servalcatty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray: 4.33.0 -> 4.34.0
Date: Sun, 10 Jan 2021 14:13:51 +0000
Message-ID: <108805.rc554573436@nixpkgs.nixlore.dev>
In-Reply-To: <108805.rc554204307@nixpkgs.nixlore.dev>
References: <108805@nixpkgs.nixlore.dev> <108805.rc554204307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108805#discussion_r554573436
X-GitHub-Login: servalcatty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/default.nix b/pkgs/tools/networking/v2ray/default.nix
> @@ -50,8 +50,8 @@ let
>      buildPhase = ''
>        runHook preBuild
>  
> -      go build -o v2ray v2ray.com/core/main
> -      go build -o v2ctl v2ray.com/core/infra/control/main
> +      go build -v -p $NIX_BUILD_CORES -o v2ray ./main

@SuperSandro2000 It do reduce the executable size. Thanks.
