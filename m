From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Mar 2023 23:32:40 +0000
Message-ID: <209870.rc1133342442@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.87225ff54dd6@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.87225ff54dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1133342442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -73,6 +73,7 @@ let ccache = stdenv.mkDerivation rec {
>      # will end up calling ccache for the given cacheDir
>      links = {unwrappedCC, extraConfig}: stdenv.mkDerivation {
>        name = "ccache-links";

```suggestion
      pname = "ccache-links";
```
