From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Sun, 16 Jul 2023 16:03:15 +0000
Message-ID: <243220.rc1264707366@nixpkgs.nixlore.dev>
In-Reply-To: <243220.patch.e4263f5e9ad6@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev> <243220.patch.e4263f5e9ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#discussion_r1264707366
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-contrib-core/default.nix b/pkgs/development/python-modules/jupyter-contrib-core/default.nix
> @@ -0,0 +1,32 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, jupyter-core
> +, lib
> +, notebook

> [Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)

```suggestion
{ lib
, buildPythonPackage
, fetchFromGitHub
, jupyter-core
, notebook
```

same suggestion for the other files
