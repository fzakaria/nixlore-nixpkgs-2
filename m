From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credstash: fix nativeBuildInputs
Date: Fri, 31 Jul 2020 20:52:40 +0000
Message-ID: <92561.rc463831862@nixpkgs.nixlore.dev>
In-Reply-To: <92561.patch.ca396836c6d0@nixpkgs.nixlore.dev>
References: <92561@nixpkgs.nixlore.dev> <92561.patch.ca396836c6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92561#discussion_r463831862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/credstash/default.nix b/pkgs/development/python-modules/credstash/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, buildPythonPackage, fetchPypi, cryptography, boto3, pyyaml, docutils, nose }:
> +{ stdenv, buildPythonPackage, fetchPypi, cryptography, boto3, pyyaml, docutils, pytest }:
>  
>  buildPythonPackage rec {
>    pname = "credstash";

place after version, github doesn't allow me to place correct :(
```suggestion
  pname = "credstash";
  disabled = isPy27;
```
