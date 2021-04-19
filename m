From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Mon, 19 Apr 2021 00:17:27 +0000
Message-ID: <119819.rc615481226@nixpkgs.nixlore.dev>
In-Reply-To: <119819.patch.a059c6fd8e4b@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev> <119819.patch.a059c6fd8e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r615481226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-glm/default.nix b/pkgs/development/python-modules/dask-glm/default.nix
> @@ -19,6 +20,7 @@ buildPythonPackage rec {
>      sha256 = "58b86cebf04fe5b9e58092e1c467e32e60d01e11b71fdc628baaa9fc6d1adee5";
>    };
>  
> +  nativeBuildInputs = [ setuptools_scm ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
```
