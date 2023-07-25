From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: init at unstable-2023-06-03
Date: Tue, 25 Jul 2023 10:54:12 +0000
Message-ID: <244979.rc1273359374@nixpkgs.nixlore.dev>
In-Reply-To: <244979.patch.87b9b9f5729d@nixpkgs.nixlore.dev>
References: <244979@nixpkgs.nixlore.dev> <244979.patch.87b9b9f5729d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244979#discussion_r1273359374
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, argtable, libserialport, IOKit }:
> +
> +stdenv.mkDerivation {
> +  pname = "blisp";
> +  version = "unstable-2023-06-03"; # update when next stable release supports building without vendored libraries

suggestion: put this after the end of expression, as a TODO.


```suggestion
  version = "unstable-2023-06-03";
```
