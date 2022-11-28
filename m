From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shells/zsh: add zsh-histdb
Date: Mon, 28 Nov 2022 02:39:38 +0000
Message-ID: <203103.rc1033074699@nixpkgs.nixlore.dev>
In-Reply-To: <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
References: <203103@nixpkgs.nixlore.dev> <203103.patch.cc26422aa62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203103#discussion_r1033074699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-histdb-fzf/default.nix b/pkgs/shells/zsh/zsh-histdb-fzf/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub, fzf, zsh-histdb }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zsh-histdb-fzf";
> +  version = src.rev;

```suggestion
  version = "unstable-XXXX-XX-XX"
```
replace the placeholders with the date of the commit.
