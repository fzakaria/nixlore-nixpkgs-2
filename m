From: "Azd325" <Azd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add aarch64-darwin to platforms
Date: Sat, 05 Nov 2022 13:54:12 +0000
Message-ID: <199695.rc1014638762@nixpkgs.nixlore.dev>
In-Reply-To: <199695.rc1014637940@nixpkgs.nixlore.dev>
References: <199695@nixpkgs.nixlore.dev> <199695.rc1014637940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199695#discussion_r1014638762
X-GitHub-Login: Azd325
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

Yes, you're right, it blows up the commit. It was auto formatted by `nixfmt`. Reverted these lines.
Are there any requirements to a default formatting?
