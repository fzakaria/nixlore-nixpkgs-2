From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 18 Mar 2021 19:17:48 +0000
Message-ID: <116747.rc597170533@nixpkgs.nixlore.dev>
In-Reply-To: <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.patch.dd2a8245a151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r597170533
X-GitHub-Login: sikmir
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

```suggestion
  version = "2020-06-22";
```
