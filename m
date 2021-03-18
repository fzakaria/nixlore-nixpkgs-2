From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 18 Mar 2021 19:24:03 +0000
Message-ID: <116747.rc597175047@nixpkgs.nixlore.dev>
In-Reply-To: <116747.rc597170533@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.rc597170533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r597175047
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +{ xcodeWrapperArgs ? { }
> +, xcodeWrapper ? xcodeenv.composeXcodeWrapper xcodeWrapperArgs
> +, androidPkgs ? androidenv.androidPkgs_9_0.androidsdk }:
> +
> +buildGoPackage rec {
> +  pname = "gomobile";
> +  version = "20200622-${lib.strings.substring 0 7 src.rev}";

Sure. Done.
