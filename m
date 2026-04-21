From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clarifying edits to cross-compilation docs
Date: Tue, 21 Apr 2026 11:56:08 +0000
Message-ID: <127115.rc3117223137@nixpkgs.nixlore.dev>
In-Reply-To: <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
References: <127115@nixpkgs.nixlore.dev> <127115.patch.1fdac5afd2d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127115#discussion_r3117223137
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -152,7 +159,6 @@ Add the following to your `mkDerivation` invocation.
>  ```nix
>  { depsBuildBuild = [ buildPackages.stdenv.cc ]; }
>  ```
> -

I'd keep this empty line.
