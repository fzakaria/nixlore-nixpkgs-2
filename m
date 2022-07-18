From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chenglou92.rescript-vscode: 1.3.0 -> 1.6.0
Date: Mon, 18 Jul 2022 21:43:28 +0000
Message-ID: <181996.rc923886487@nixpkgs.nixlore.dev>
In-Reply-To: <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
References: <181996@nixpkgs.nixlore.dev> <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181996#discussion_r923886487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
> @@ -1,21 +1,31 @@
> -{ lib, stdenv, fetchFromGitHub, bash, ocaml }:
> +{ lib, stdenv, fetchFromGitHub, bash, ocaml, dune_3, extensionVersion }:

```suggestion
{ lib, stdenv, fetchFromGitHub, bash, ocaml, dune_3, version }:
```
and the other variables respectively
