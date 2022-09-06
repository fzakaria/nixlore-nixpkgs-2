From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: 0.7.0 -> 0.7.3
Date: Tue, 06 Sep 2022 10:40:22 +0000
Message-ID: <185770.rc963549177@nixpkgs.nixlore.dev>
In-Reply-To: <185770.rc944480247@nixpkgs.nixlore.dev>
References: <185770@nixpkgs.nixlore.dev> <185770.rc944480247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185770#discussion_r963549177
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -1,25 +1,45 @@
> -{ lib, stdenv, rustPlatform, fetchFromGitea, protobuf, testers, Security, garage }:
> +{ lib, stdenv, rustPlatform, fetchFromGitea, openssl, pkg-config, protobuf,
> +  testers, Security, garage }:

Addressed in 654192bd631548f5689102799f22090ab810682e
