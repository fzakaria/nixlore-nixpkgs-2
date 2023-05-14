From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] powerdns-admin: 0.3.0 -> 0.4.1
Date: Sun, 14 May 2023 19:17:35 +0000
Message-ID: <227642.rc1193196069@nixpkgs.nixlore.dev>
In-Reply-To: <227642.patch.687190464212@nixpkgs.nixlore.dev>
References: <227642@nixpkgs.nixlore.dev> <227642.patch.687190464212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227642#discussion_r1193196069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-sessionstore/default.nix b/pkgs/development/python-modules/flask-sessionstore/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchPypi
> +, buildPythonPackage
> +, flask
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Flask-Sessionstore";

```suggestion
  pname = "flask-sessionstore";
```
we normalize according to PEP0503
