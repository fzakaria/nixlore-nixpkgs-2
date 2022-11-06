From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add aarch64-darwin to platforms
Date: Sun, 06 Nov 2022 23:46:09 +0000
Message-ID: <199695.rc1014915494@nixpkgs.nixlore.dev>
In-Reply-To: <199695.rc1014637940@nixpkgs.nixlore.dev>
References: <199695@nixpkgs.nixlore.dev> <199695.rc1014637940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199695#discussion_r1014915494
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -13,37 +13,38 @@ let
>    srcs = rec {
>      x86_64-linux = {
>        stable = fetchurl {
> -        url = "https://dl.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
> +        url =

nixpkgs-fmt is the most used one afaik

There's a rfc which will codify a formatter https://github.com/NixOS/rfcs/pull/101
