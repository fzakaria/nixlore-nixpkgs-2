From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbonsai: init at 1.0.0
Date: Thu, 04 Mar 2021 11:56:29 +0000
Message-ID: <115062.rc587409056@nixpkgs.nixlore.dev>
In-Reply-To: <115062.patch.75078f712d5c@nixpkgs.nixlore.dev>
References: <115062@nixpkgs.nixlore.dev> <115062.patch.75078f712d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115062#discussion_r587409056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cbonsai/default.nix b/pkgs/games/cbonsai/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchFromGitLab, ncurses, pkg-config }:
> +stdenv.mkDerivation rec {
> +  version = "1.0.0";
> +  pname = "cbonsai";
> +  src = fetchFromGitLab {

```suggestion
{ stdenv, lib, fetchFromGitLab, ncurses, pkg-config }:

stdenv.mkDerivation rec {
  pname = "cbonsai";
  version = "1.0.0";

  src = fetchFromGitLab {
```
