From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcstat: 2017-05-28 -> 0.0.1
Date: Mon, 28 Feb 2022 09:21:12 +0000
Message-ID: <161341.rc815706577@nixpkgs.nixlore.dev>
In-Reply-To: <161341.rc815491611@nixpkgs.nixlore.dev>
References: <161341@nixpkgs.nixlore.dev> <161341.rc815491611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161341#discussion_r815706577
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pcstat/default.nix b/pkgs/tools/system/pcstat/default.nix
> @@ -1,19 +1,17 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ lib, buildGoModule, fetchFromGitHub }:
>  
> -buildGoPackage {
> +buildGoModule rec {
>    pname = "pcstat-unstable";

You are right again. Thanks for the review.
