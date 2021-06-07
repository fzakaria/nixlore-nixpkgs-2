From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Parse as CommonMark
Date: Mon, 07 Jun 2021 02:41:06 +0000
Message-ID: <125838.rc646237607@nixpkgs.nixlore.dev>
In-Reply-To: <125838.patch.3c78ad2561a8@nixpkgs.nixlore.dev>
References: <125838@nixpkgs.nixlore.dev> <125838.patch.3c78ad2561a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125838#discussion_r646237607
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -113,15 +112,18 @@ On less powerful machines, it can be inconvenient to cross-compile a package onl
> [...]
>  Add the following to your `mkDerivation` invocation.
> +
>  ```nix
>  depsBuildBuild = [ buildPackages.stdenv.cc ];
>  ```
>  
> -####  My package's testsuite needs to run host platform code. {#cross-testsuite-runs-host-code}
> +#### My package’s testsuite needs to run host platform code. {#cross-testsuite-runs-host-code}

quote
