From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add jdk11 jre and headless jre
Date: Sun, 20 Sep 2020 08:17:42 +0000
Message-ID: <98275.rc491667166@nixpkgs.nixlore.dev>
In-Reply-To: <98275.patch.3e9366ac9327@nixpkgs.nixlore.dev>
References: <98275@nixpkgs.nixlore.dev> <98275.patch.3e9366ac9327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98275#discussion_r491667166
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
> @@ -0,0 +1,43 @@
> +{ jdk
> +, runCommand
> +, patchelf
> +, lib
> +, modules ? [

How did you choose the list of modules?  (Notably, it excludes javafx.)
