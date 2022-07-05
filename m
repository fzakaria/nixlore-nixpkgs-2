From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{qt5ct,qt5}: add qt5ct as a possible value for qt5.platformTheme
Date: Tue, 05 Jul 2022 14:24:24 +0000
Message-ID: <180240.rc913860906@nixpkgs.nixlore.dev>
In-Reply-To: <180240.rc913853985@nixpkgs.nixlore.dev>
References: <180240@nixpkgs.nixlore.dev> <180240.rc913853985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180240#discussion_r913860906
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qt5ct.nix b/nixos/modules/programs/qt5ct.nix
> @@ -1,31 +1,11 @@
> -{ config, lib, pkgs, ... }:
> +{ lib, ... }:
>  
>  with lib;
>  
>  {
>    meta.maintainers = [ maintainers.romildo ];

Yeah, if you want. If not, you don't need to.

But still, I think you should remove the maintainership on the `programs.qt5ct`. It is weird to be a maintainer of a removed module I think.
