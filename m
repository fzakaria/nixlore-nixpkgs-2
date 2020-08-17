From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rdflib-jsonld: init at 0.5.0
Date: Mon, 17 Aug 2020 19:31:03 +0000
Message-ID: <95711.rc471729157@nixpkgs.nixlore.dev>
In-Reply-To: <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
References: <95711@nixpkgs.nixlore.dev> <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95711#discussion_r471729157
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdflib-jsonld/default.nix b/pkgs/development/python-modules/rdflib-jsonld/default.nix
> @@ -0,0 +1,23 @@
> +{ buildPythonPackage
> +, fetchurl
> +, lib
> +
> +, rdflib
> +}:
> +buildPythonPackage rec {
> +  name = "rdflib-jsonld";

```suggestion
  pname = "rdflib-jsonld";
```
