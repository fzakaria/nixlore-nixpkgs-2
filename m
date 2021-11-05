From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Fri, 05 Nov 2021 09:09:39 +0000
Message-ID: <143689.rc743491493@nixpkgs.nixlore.dev>
In-Reply-To: <143689.rc743257951@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev> <143689.rc743257951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#discussion_r743491493
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -1,22 +1,14 @@
> -{ lib, python3, groff, less, fetchFromGitHub, fetchpatch }:
> +{ lib, python3, groff, less, fetchFromGitHub }:
>  let
>    py = python3.override {
>      packageOverrides = self: super: {
> -      awscrt = super.awscrt.overridePythonAttrs (oldAttrs: rec {

Thx for the input :+1:
