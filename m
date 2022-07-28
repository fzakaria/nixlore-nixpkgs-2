From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 17:18:40 +0000
Message-ID: <180732.rc932494546@nixpkgs.nixlore.dev>
In-Reply-To: <180732.patch.4ac01255867d@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.patch.4ac01255867d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932494546
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gl3w/default.nix b/pkgs/development/libraries/gl3w/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchFromGitHub, python3, cmake, libglvnd, libGLU }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gl3w";
> +  version = "2022-03-24";

It doesn't look like this project has stable releases. (Please update the commit message as well.)

```suggestion
  version = "unstable-2022-03-24";
```
