From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallgen: init at unstable-2021-02-21
Date: Fri, 23 Apr 2021 17:12:29 +0000
Message-ID: <120340.rc619377250@nixpkgs.nixlore.dev>
In-Reply-To: <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
References: <120340@nixpkgs.nixlore.dev> <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120340#discussion_r619377250
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wallgen/default.nix b/pkgs/applications/misc/wallgen/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildPythonApplication, fetchFromGitHub, pillow, click, cython, scipy, flask, gevent, numpy, scikitimage, loguru }:
> +
> +buildPythonApplication rec {
> +
> +  pname = "wallgen";

For consistency's sake, the whitespace here should be removed.
```suggestion
buildPythonApplication rec {
  pname = "wallgen";
```
