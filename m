From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyatv: move pytestCheckHook to checkInputs
Date: Fri, 16 Oct 2020 07:04:57 +0000
Message-ID: <100499.rc506105832@nixpkgs.nixlore.dev>
In-Reply-To: <100499.patch.f0719a0115e6@nixpkgs.nixlore.dev>
References: <100499@nixpkgs.nixlore.dev> <100499.patch.f0719a0115e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100499#discussion_r506105832
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
> @@ -11,15 +11,20 @@
> [...]
> +, fetchFromGitHub
> +, pytestCheckHook
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pyatv";
> -  version = "0.7.2";
> +  version = "v0.7.4";

v prefix is a version control convention to distinguish between branches and releases, it should be left off
```suggestion
  version = "0.7.4";
```
