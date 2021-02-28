From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: init at 0.2
Date: Sun, 28 Feb 2021 17:47:34 +0000
Message-ID: <114038.rc584331546@nixpkgs.nixlore.dev>
In-Reply-To: <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
References: <114038@nixpkgs.nixlore.dev> <114038.patch.33e5a09cb6f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114038#discussion_r584331546
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, buildDunePackage }:

```suggestion
{ lib, fetchFromGitHub, buildDunePackage }:
```
