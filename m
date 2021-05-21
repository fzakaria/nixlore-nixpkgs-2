From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge: 1.8.1 -> 1.9.0
Date: Fri, 21 May 2021 23:19:24 +0000
Message-ID: <123937.rc637294610@nixpkgs.nixlore.dev>
In-Reply-To: <123937.patch.de3f9557a42d@nixpkgs.nixlore.dev>
References: <123937@nixpkgs.nixlore.dev> <123937.patch.de3f9557a42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123937#discussion_r637294610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -1,45 +1,50 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, git, pkg-config, python3
> +{ stdenv, fetchurl, fetchFromGitHub, cmake, git, pkg-config, python3

```suggestion
{ stdenv, lib, fetchurl, fetchFromGitHub, cmake, git, pkg-config, python3
```
