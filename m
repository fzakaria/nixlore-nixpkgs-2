From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytop: remove
Date: Wed, 14 Oct 2020 16:16:51 +0000
Message-ID: <100453.rc504806305@nixpkgs.nixlore.dev>
In-Reply-To: <100453.rc504363630@nixpkgs.nixlore.dev>
References: <100453@nixpkgs.nixlore.dev> <100453.rc504363630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100453#discussion_r504806305
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
> @@ -1,28 +0,0 @@
> -{ stdenv, buildGoModule, fetchFromGitHub }:
> -
> -buildGoModule rec {
> -  pname = "gotop";
> -  version = "4.0.1";
> -
> -  src = fetchFromGitHub {
> -    owner = "xxxserxxx";

I should have checked first. Thanks
