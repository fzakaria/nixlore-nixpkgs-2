From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Tue, 10 Aug 2021 05:53:54 +0000
Message-ID: <89787.rc685710638@nixpkgs.nixlore.dev>
In-Reply-To: <89787.rc549550728@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.rc549550728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r685710638
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
> @@ -0,0 +1,188 @@
> +{ lib, stdenv, fetchhg, cmake, pkgconfig, installShellFiles, symlinkJoin,
> +  xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:

A personal preference of mine is one input per line, it makes future diffs easier to read and reduces the chance for merge conflicts:

```
{ lib
, stdenv
, fetchhg,
# ...
}:
