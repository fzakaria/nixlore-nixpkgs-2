From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Wed, 14 Apr 2021 19:18:53 +0000
Message-ID: <119444.rc613524628@nixpkgs.nixlore.dev>
In-Reply-To: <119444.rc613520060@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.rc613520060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r613524628
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/15.nix b/pkgs/development/compilers/openjdk/openjfx/15.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchFromGitHub, writeText, openjdk11_headless, gradleGen
> +{ stdenv, lib, fetchFromGitHub, writeText, openjdk11_headless, gradle_5_6

Fixed in f42d55d6f1f

My original plan was to remove Gradle 4.
