From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [staging] wafHook: Don't wrap Python 2
Date: Thu, 10 Dec 2020 15:19:07 +0000
Message-ID: <106533.rc540253513@nixpkgs.nixlore.dev>
In-Reply-To: <106533.rc540251986@nixpkgs.nixlore.dev>
References: <106533@nixpkgs.nixlore.dev> <106533.rc540251986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106533#discussion_r540253513
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/wafHook/default.nix b/pkgs/development/tools/build-managers/wafHook/default.nix
> @@ -1,7 +1,6 @@
> -{ lib, stdenv, pkgs, python, makeSetupHook, waf }:
> +{ lib, stdenv, pkgs, makeSetupHook, waf }:
>  
>  makeSetupHook {
> -  deps = [ python ];

Good idea, but I'm going to target staging soon and I was told that PRs to staging should not include changelog to prevent annoying conflicts
