From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk_11_0.stdenv: replace extraBuildInputs with CF from 11.0 SDK
Date: Sun, 11 Jun 2023 16:28:29 +0000
Message-ID: <234863.rc1225860926@nixpkgs.nixlore.dev>
In-Reply-To: <234863.rc1225420362@nixpkgs.nixlore.dev>
References: <234863@nixpkgs.nixlore.dev> <234863.rc1225420362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234863#discussion_r1225860926
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -61,7 +61,9 @@ let
>    mkStdenv = stdenv:
>      if stdenv.isAarch64 then stdenv
>      else
> +

I pushed an updated commit without the newline. I’m not sure how it ended up there, but it’s gone.
