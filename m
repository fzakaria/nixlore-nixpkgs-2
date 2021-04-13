From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] todofi.sh: init at 1.0.0
Date: Tue, 13 Apr 2021 16:54:04 +0000
Message-ID: <119334.rc612620136@nixpkgs.nixlore.dev>
In-Reply-To: <119334.patch.599e88c994a0@nixpkgs.nixlore.dev>
References: <119334@nixpkgs.nixlore.dev> <119334.patch.599e88c994a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119334#discussion_r612620136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/todofi.sh/default.nix b/pkgs/applications/office/todofi.sh/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +let
> +  version = "1.0.0";
> +in stdenv.mkDerivation {
> +  pname = "todofi.sh";
> +  inherit version;

```suggestion
{ lib, stdenv, fetchFromGitHub }:

stdenv.mkDerivation rec {
  pname = "todofi.sh";
  version = "1.0.0";
```
