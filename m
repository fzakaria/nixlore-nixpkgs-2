From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.restinstance: init at 1.3.0
Date: Fri, 01 Sep 2023 09:21:43 +0000
Message-ID: <252734.rc1312793728@nixpkgs.nixlore.dev>
In-Reply-To: <252734.patch.f5195c0effb1@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev> <252734.patch.f5195c0effb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734#discussion_r1312793728
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, jsonschema, nox }:
> +
> +buildPythonPackage rec {
> +  pname = "RESTinstance";

`pname`s should be normalized, see https://nixos.org/manual/nixpkgs/stable/#contributing

```suggestion
  pname = "restinstance";
```
