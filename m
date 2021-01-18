From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets.plugins.{alternative,copyartifacts}: fix evaluation
Date: Mon, 18 Jan 2021 08:38:46 +0000
Message-ID: <109679.rc559394222@nixpkgs.nixlore.dev>
In-Reply-To: <109679.patch.02afbaf94e0e@nixpkgs.nixlore.dev>
References: <109679@nixpkgs.nixlore.dev> <109679.patch.02afbaf94e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109679#discussion_r559394222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, beets, pythonPackages, glibcLocales }:
> +{ lib, stdenv, fetchFromGitHub, beets, pythonPackages, glibcLocales }:

```suggestion
{ lib, fetchFromGitHub, beets, pythonPackages, glibcLocales }:
```
