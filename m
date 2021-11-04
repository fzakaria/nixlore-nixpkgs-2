From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpsxdec: init at 1.05
Date: Thu, 04 Nov 2021 03:34:35 +0000
Message-ID: <144454.rc742513747@nixpkgs.nixlore.dev>
In-Reply-To: <144454.rc742094560@nixpkgs.nixlore.dev>
References: <144454@nixpkgs.nixlore.dev> <144454.rc742094560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144454#discussion_r742513747
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/jpsxdec/default.nix b/pkgs/tools/games/jpsxdec/default.nix
> @@ -0,0 +1,80 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, jdk
> +, jre ? jdk

This was deliberate, it needs to be built with openjdk8, but it can be run with any. I'd prefer to run it with the default jre because of HiDPI, etc.
