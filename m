From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs manual: add an alternative example in stdenv-separateDebugInfo
Date: Thu, 28 Sep 2023 18:16:32 +0000
Message-ID: <257861.rc1340519296@nixpkgs.nixlore.dev>
In-Reply-To: <257861.rc1340465113@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev> <257861.rc1340465113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861#discussion_r1340519296
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -991,13 +991,45 @@ Hook executed at the end of the fixup phase.
> [...]
> +  myDebugInfoDirs = pkgs.symlinkJoin {
> +    name = "myDebugInfoDirs";
> +    paths = [
> +      pkgs.glibc.debug
> +      pkgs.ncurses.debug
> +      pkgs.openssl.debug
> +      pkgs.readline.debug
> +    ];

Sure, I just got into the habit of not using with, but it is not an issue here.
