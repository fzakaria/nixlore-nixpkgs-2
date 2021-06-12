From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-re2: init at 0.1.20210601
Date: Sat, 12 Jun 2021 19:13:49 +0000
Message-ID: <99938.rc650425534@nixpkgs.nixlore.dev>
In-Reply-To: <99938.patch.7284464a8db4@nixpkgs.nixlore.dev>
References: <99938@nixpkgs.nixlore.dev> <99938.patch.7284464a8db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99938#discussion_r650425534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-re2/default.nix b/pkgs/development/python-modules/google-re2/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, pythonAtLeast, fetchPypi, pybind11, re2, six }:
> +
> +buildPythonPackage rec {
> +  pname = "google-re2";
> +  version = "0.1.20210601";
> +  disabled = !pythonAtLeast "3.6";

```suggestion
  disabled = pythonOlder "3.6";
```
