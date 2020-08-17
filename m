From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rdflib-jsonld: init at 0.5.0
Date: Mon, 17 Aug 2020 22:38:56 +0000
Message-ID: <95711.rc471812833@nixpkgs.nixlore.dev>
In-Reply-To: <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
References: <95711@nixpkgs.nixlore.dev> <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95711#discussion_r471812833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdflib-jsonld/default.nix b/pkgs/development/python-modules/rdflib-jsonld/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "rdflib-jsonld";
> +  version = "0.5.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4f7d55326405071c7bce9acf5484643bcb984eadb84a6503053367da207105ed";
> +  };

```suggestion
  };
```
