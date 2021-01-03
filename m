From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Sun, 03 Jan 2021 05:40:58 +0000
Message-ID: <107784.rc550959682@nixpkgs.nixlore.dev>
In-Reply-To: <107784.rc550840278@nixpkgs.nixlore.dev>
References: <107784@nixpkgs.nixlore.dev> <107784.rc550840278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784#discussion_r550959682
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -17,16 +17,16 @@
> [...]
>  }:
>  
>  let
>    runtimeDependencies = [
>      cups
>    ] ++ stdenv.lib.optionals enableGTK [
> -    glib cairo gtk3
> +    cairo glib gtk3

Squashed.
