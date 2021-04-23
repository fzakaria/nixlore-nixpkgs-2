From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallgen: init at unstable-2021-02-21
Date: Fri, 23 Apr 2021 16:12:13 +0000
Message-ID: <120340.rc619340078@nixpkgs.nixlore.dev>
In-Reply-To: <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
References: <120340@nixpkgs.nixlore.dev> <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120340#discussion_r619340078
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wallgen/default.nix b/pkgs/applications/misc/wallgen/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pillow, click, cython, scipy, flask, gevent, numpy, scikitimage, loguru }:
> +
> +buildPythonApplication rec {
> +
> +  pname = "wallgen";
> +  version = "wallgen-unstable-2021-02-21";

```suggestion
  pname = "wallgen";
  version = "unstable-2021-02-21";
```
