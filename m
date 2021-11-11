From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rdflib-jsonld: remove as deprecated
Date: Thu, 11 Nov 2021 13:06:12 +0000
Message-ID: <144818.rc747483266@nixpkgs.nixlore.dev>
In-Reply-To: <144818.patch.7e0d7e407525@nixpkgs.nixlore.dev>
References: <144818@nixpkgs.nixlore.dev> <144818.patch.7e0d7e407525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144818#discussion_r747483266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -79,6 +79,7 @@ mapAliases ({
>    pytest_xdist = pytest-xdist; # added 2021-01-04
>    python_simple_hipchat = python-simple-hipchat; # added 2021-07-21
>    qasm2image = throw "qasm2image is no longer maintained (since November 2018), and is not compatible with the latest pythonPackages.qiskit versions."; # added 2020-12-09
> +  rdflib-jsonld = throw "not compatible with rdflib 6"; # added 2021-11-05

```suggestion
  rdflib-jsonld = throw "rdflib-jsonld is not compatible with rdflib 6"; # added 2021-11-05
```
