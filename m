From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Thu, 27 Apr 2023 09:33:25 +0000
Message-ID: <226145.rc1178883920@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.7eec7e1fdf2e@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.7eec7e1fdf2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1178883920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -50,7 +50,7 @@ rec {
>          else if final.isFreeBSD             then "fblibc"
>          else if final.isNetBSD              then "nblibc"
>          else if final.isAvr                 then "avrlibc"
> -        else if final.isNone                then "newlib"
> +        else if final.isUefi                then "none" # TODO: execute can actually be QEMU?

I don't understand what this `TODO` is saying.
