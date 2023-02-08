From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.3.1 -> 0.4.0
Date: Wed, 08 Feb 2023 11:23:06 +0000
Message-ID: <215211.rc1099998343@nixpkgs.nixlore.dev>
In-Reply-To: <215211.rc1099486965@nixpkgs.nixlore.dev>
References: <215211@nixpkgs.nixlore.dev> <215211.rc1099486965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215211#discussion_r1099998343
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -40,37 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> -    pcre
> -    libepoxy
> -    at-spi2-core
> -    dbus
> +    pcre2
>      icu
>      libsignal-protocol-c
> -    librsvg

> The about screen now works without this dependency and I also couldn't find any reference of it in the source code anymore.

+1, nor in Dino's build environment definition: https://github.com/dino/dino/blob/5568bbc6bf505c4f8ea93fc460dbeff6f4d36e15/.github/workflows/build.yml
