From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajit_2_0: 2.0.5-2020-09-27 -> 2.0.5-2020-12-28, luajit_2_1: 2.1.0-2020-09-30 -> 2.1.0-2020-12-28
Date: Sat, 02 Jan 2021 08:40:56 +0000
Message-ID: <108198.rc550859607@nixpkgs.nixlore.dev>
In-Reply-To: <108198.patch.39aa3e4ae32a@nixpkgs.nixlore.dev>
References: <108198@nixpkgs.nixlore.dev> <108198.patch.39aa3e4ae32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108198#discussion_r550859607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
> @@ -1,10 +1,10 @@
>  { self, callPackage, lib }:
>  callPackage ./default.nix {
>    inherit self;
> -  version = "2.0.5-2020-09-27";
> -  rev = "e8ec6fe";

Can we please use long revs? Short revs are insecure.
