From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Wed, 28 Apr 2021 12:46:45 +0000
Message-ID: <120763.rc622143523@nixpkgs.nixlore.dev>
In-Reply-To: <120763.patch.117315c7954d@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.patch.117315c7954d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r622143523
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/roswell/default.nix b/pkgs/development/tools/roswell/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenv, fetchFromGitHub, curl, autoconf, automake, makeWrapper, sbcl}:

I missed this, apologies.

```suggestion
{ lib, stdenv, fetchFromGitHub, curl, autoconf, automake, makeWrapper, sbcl }:
```
