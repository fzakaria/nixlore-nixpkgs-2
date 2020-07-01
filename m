From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 3.4.1 -> 3.7.10
Date: Wed, 01 Jul 2020 10:53:30 +0000
Message-ID: <91589.rc448281949@nixpkgs.nixlore.dev>
In-Reply-To: <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
References: <91589@nixpkgs.nixlore.dev> <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91589#discussion_r448281949
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -1,29 +1,23 @@
> -{ stdenv, fetchurl, perl, zlib, makeWrapper }:
> +{ stdenv, fetchFromGitHub, asciidoc-full, gperf, perl, autoconf, zlib, makeWrapper }:

```suggestion
{ stdenv, fetchFromGitHub, asciidoc-full, gperf, perl, autoreconfHook, zlib, makeWrapper }:
```
