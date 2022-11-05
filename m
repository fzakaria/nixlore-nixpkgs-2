From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add aarch64-darwin to platforms
Date: Sat, 05 Nov 2022 13:48:30 +0000
Message-ID: <199695.rc1014637940@nixpkgs.nixlore.dev>
In-Reply-To: <199695.patch.be7eb483b879@nixpkgs.nixlore.dev>
References: <199695@nixpkgs.nixlore.dev> <199695.patch.be7eb483b879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199695#discussion_r1014637940
X-GitHub-Login: wegank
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

These break lines seem unnecessary to me and also make diff bigger. Otherwise LGTM
