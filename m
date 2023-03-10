From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] changedetection-io: 0.39.22.1 -> 0.40.3
Date: Fri, 10 Mar 2023 19:45:14 +0000
Message-ID: <220538.rc1132811586@nixpkgs.nixlore.dev>
In-Reply-To: <220538.patch.3279cb4433fe@nixpkgs.nixlore.dev>
References: <220538@nixpkgs.nixlore.dev> <220538.patch.3279cb4433fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220538#discussion_r1132811586
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-expects-json/default.nix b/pkgs/development/python-modules/flask-expects-json/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchPypi
> +, flask
> +, jsonschema
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flask-expects-json";
> +  version = "1.7.0";

```suggestion
  version = "1.7.0";
  format = "setuptools";
```

We try to make format a required attribute.
