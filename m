From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Fri, 29 Oct 2021 16:03:55 +0000
Message-ID: <143679.rc739363319@nixpkgs.nixlore.dev>
In-Reply-To: <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r739363319
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,36 @@
> +{ lib,
> +buildPythonPackage,
> +python3Packages,
> +pythonOlder }:

```suggestion
{ lib
, buildPythonPackage
, python3Packages
, pythonOlder 
}:
```
