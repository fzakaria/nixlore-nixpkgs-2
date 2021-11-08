From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-httpauth: 4.4.0 -> 4.5.0
Date: Mon, 08 Nov 2021 10:48:09 +0000
Message-ID: <145054.rc744605796@nixpkgs.nixlore.dev>
In-Reply-To: <145054.patch.548d58d7a0f2@nixpkgs.nixlore.dev>
References: <145054@nixpkgs.nixlore.dev> <145054.patch.548d58d7a0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145054#discussion_r744605796
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-httpauth/default.nix b/pkgs/development/python-modules/flask-httpauth/default.nix
> @@ -1,16 +1,18 @@
> -{ lib, python, isPy3k, buildPythonPackage, fetchPypi, flask }:
> +{ lib, python, isPy3k, buildPythonPackage, fetchPypi, pytest, flask }:
>  
>  buildPythonPackage rec {
>    pname = "Flask-HTTPAuth";

```suggestion
  pname = "flask-httpauth";
```

We should follow [PEP-503](https://nixos.org/manual/nixpkgs/stable/#contributing) here.
