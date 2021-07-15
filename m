From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: 2021.703.0 -> 2021.707.0
Date: Thu, 15 Jul 2021 18:36:43 +0000
Message-ID: <130283.rc670715647@nixpkgs.nixlore.dev>
In-Reply-To: <130283.patch.af72bf007b1d@nixpkgs.nixlore.dev>
References: <130283@nixpkgs.nixlore.dev> <130283.patch.af72bf007b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130283#discussion_r670715647
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -16,13 +16,13 @@ let
>  
>  in stdenv.mkDerivation rec {
>    pname = "osu-lazer";
> -  version = "2021.703.0";
> +  version = "2021.707.0-lazer";

```suggestion
  version = "2021.707.0";
```

It tagged both `2021.707.0` and `2021.707.0-lazer` to the same commit. I'm not sure why there are two but we should not include this suffix in `version`.
