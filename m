From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 15:16:10 +0000
Message-ID: <115189.rc588372655@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.3b8ff6e8558c@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.3b8ff6e8558c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r588372655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsluv/default.nix b/pkgs/development/python-modules/hsluv/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "hsluv";
> +  version = "5.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-/+qYspxqfSWkKW7tQAtJHIn9iTZYBqD2Ru3kTAQ3J/o=";
> +  };

```suggestion
  };
  
  pythonImportsCheck = [ "hsluv" ];
```
