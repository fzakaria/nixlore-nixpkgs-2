From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Fri, 22 Jan 2021 08:52:25 +0000
Message-ID: <110201.rc562477352@nixpkgs.nixlore.dev>
In-Reply-To: <110201.patch.201b24adc5ca@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev> <110201.patch.201b24adc5ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#discussion_r562477352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -1,23 +1,19 @@
> -{ fetchFromGitHub, python3Packages, lib, stdenv, git, graphviz }:
> +{ fetchPypi, python3Packages, lib, stdenv, git, graphviz, cram, pytest }:

fetchPypi can only be used in python packages like this.

```suggestion
{ python3Packages, lib, stdenv, git, graphviz, cram, pytest }:
```
