From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 28 Mar 2023 21:36:17 +0000
Message-ID: <209870.rc1151175217@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1150872541@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1150872541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1151175217
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -97,7 +98,7 @@ in rec {
>      constituents = lib.flatten [
>        [
>          "nixos.channel"
> -        "nixpkgs.tarball"
> +        #"nixpkgs.tarball"   # times out: https://hydra.nixos.org/build/213230807

I will drop the last two commits before merging.

https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1487625275
