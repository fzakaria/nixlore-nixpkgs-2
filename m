From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Mon, 18 Jan 2021 12:21:01 +0000
Message-ID: <93793.rc559528488@nixpkgs.nixlore.dev>
In-Reply-To: <93793.patch.3317b289b976@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev> <93793.patch.3317b289b976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#discussion_r559528488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/farge/default.nix b/pkgs/applications/graphics/farge/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, makeWrapper, fetchFromGitHub, bash, imagemagick, slurp, grim
> +, wl-clipboard, feh, stdenv, waylandSupport ? true, imageSupport ? true }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "farge";
> +  version = "1.0.8";
> +  src = fetchFromGitHub {

```suggestion
  version = "1.0.8";

  src = fetchFromGitHub {
```
