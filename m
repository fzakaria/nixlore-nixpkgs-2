From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpy: add missing dependency
Date: Tue, 16 Jun 2020 18:56:18 +0000
Message-ID: <90598.rc441073985@nixpkgs.nixlore.dev>
In-Reply-To: <90598.patch.9c99ba89de9c@nixpkgs.nixlore.dev>
References: <90598@nixpkgs.nixlore.dev> <90598.patch.9c99ba89de9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90598#discussion_r441073985
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
> @@ -9,10 +10,17 @@ buildPythonPackage rec {
>      sha256 = "dd8c16ca3cff1574c99fe9f5ea4019c631c327f2bdc842e8b1a5c55f5e3e9d27";
>    };
>  
> +  nativeBuildInputs = [ setuptools_scm setuptools ];

provide as part of buildPythonPackage
```suggestion
  nativeBuildInputs = [ setuptools_scm ];
```
