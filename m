From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development: stdenv.lib -> lib
Date: Sun, 17 Jan 2021 19:20:29 +0000
Message-ID: <109648.rc559225994@nixpkgs.nixlore.dev>
In-Reply-To: <109648.rc559216991@nixpkgs.nixlore.dev>
References: <109648@nixpkgs.nixlore.dev> <109648.rc559216991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109648#discussion_r559225994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-minimal.nix b/pkgs/development/java-modules/maven-minimal.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, pkgs }:
> +{ stdenv, lib, pkgs }:

I did not mean in this PR. General in another one.
