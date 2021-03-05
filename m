From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 15:16:34 +0000
Message-ID: <115189.rc588373014@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.0d5b41c3f8ac@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.0d5b41c3f8ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r588373014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchgod/default.nix b/pkgs/development/python-modules/watchgod/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "watchgod";
> +  version = "0.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-SBQNYrDr6d2c+DgTN/BjUeHy5wsiA/qcbv9OVyyoTyk=";
> +  };

```suggestion
  };
  
  pythonImportsCheck = [ "watchgod" ];
```
