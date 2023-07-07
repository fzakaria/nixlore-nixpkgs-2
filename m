From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-langservers-extracted: expose vscode-eslint, switch to vscodium
Date: Fri, 07 Jul 2023 22:08:39 +0000
Message-ID: <239650.rc1256542171@nixpkgs.nixlore.dev>
In-Reply-To: <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
References: <239650@nixpkgs.nixlore.dev> <239650.patch.0000bfe6bb74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239650#discussion_r1256542171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix b/pkgs/development/tools/language-servers/vscode-langservers-extracted/default.nix
> @@ -1,5 +1,4 @@
> -{ lib, stdenv, buildNpmPackage, fetchFromGitHub, vscode }:
> -
> +{ lib, stdenv, buildNpmPackage, fetchFromGitHub, vscodium, vscode-extensions }:

```suggestion
{ lib, stdenv, buildNpmPackage, fetchFromGitHub, vscodium, vscode-extensions }:

```
