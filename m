From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development: stdenv.lib -> lib
Date: Sun, 17 Jan 2021 18:15:42 +0000
Message-ID: <109648.rc559218056@nixpkgs.nixlore.dev>
In-Reply-To: <109648.rc559216991@nixpkgs.nixlore.dev>
References: <109648@nixpkgs.nixlore.dev> <109648.rc559216991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109648#discussion_r559218056
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-minimal.nix b/pkgs/development/java-modules/maven-minimal.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, pkgs }:
> +{ stdenv, lib, pkgs }:

> We should really remove pkgs here.

Side note: I don't think it's wise introducing unrelated changes to these kinds of PRs.
