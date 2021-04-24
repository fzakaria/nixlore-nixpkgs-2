From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] minio: 2021-02-14T04-01-33Z -> 2021-04-22T15-44-28Z
Date: Sat, 24 Apr 2021 19:19:17 +0000
Message-ID: <120457.rc619698238@nixpkgs.nixlore.dev>
In-Reply-To: <120457.rc619560964@nixpkgs.nixlore.dev>
References: <120457@nixpkgs.nixlore.dev> <120457.rc619560964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120457#discussion_r619698238
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, buildGoModule, fetchFromGitHub, nixosTests }:
> +{ lib, buildGo116Module, fetchFromGitHub, nixosTests }:
>  
> -buildGoModule rec {
> +buildGo116Module rec {

Ok I adapted it accordingly
