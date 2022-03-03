From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Thu, 03 Mar 2022 22:34:51 +0000
Message-ID: <161158.rc819118786@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc818810040@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc818810040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r819118786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -246,6 +246,8 @@ let
>              gnueabihf = lib.systems.parse.abis.musleabihf;
>              musleabi = lib.systems.parse.abis.musleabi;
>              musleabihf = lib.systems.parse.abis.musleabihf;
> +            muslabin32 = lib.systems.parse.abis.muslabin32;
> +            muslabi64 = lib.systems.parse.abis.muslabi64;

Implemented in latest push, please review.

(I tested evaluation; but my rebuild to verify the fix is still running)

~~Nope, still getting [this problem](https://github.com/NixOS/nixpkgs/pull/161158#discussion_r818327332).~~ okay, I think I've got it now.
