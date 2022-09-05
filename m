From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.telegraph: init at 2.1.0
Date: Mon, 05 Sep 2022 17:53:58 +0000
Message-ID: <189887.rc963074699@nixpkgs.nixlore.dev>
In-Reply-To: <189887.patch.991d1aa0a80b@nixpkgs.nixlore.dev>
References: <189887@nixpkgs.nixlore.dev> <189887.patch.991d1aa0a80b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189887#discussion_r963074699
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi, requests }:
> +
> +buildPythonPackage rec {
> +  pname = "telegraph";
> +  version = "2.1.0";
> +

```suggestion
  disabled = pythonOlder "3.6";

```
