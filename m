From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.threadpoolctl: 2.1.0 -> 2.2.0
Date: Sun, 08 Aug 2021 03:09:50 +0000
Message-ID: <133074.rc684706463@nixpkgs.nixlore.dev>
In-Reply-To: <133074.patch.23615cdd9e1a@nixpkgs.nixlore.dev>
References: <133074@nixpkgs.nixlore.dev> <133074.patch.23615cdd9e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133074#discussion_r684706463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/threadpoolctl/default.nix b/pkgs/development/python-modules/threadpoolctl/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>      owner = "joblib";
>      repo = pname;
>      rev = version;
> -    sha256 = "0sl6mp3b2gb0dvqkhnkmrp2g3r5c7clyyyxzq44xih6sw1pgx9df";
> +    sha256 = "7UUjbX1IpXtUAgN48Db43Zr1u360UETSUnIHD6rQRLs=";
>    };
>  
>    checkInputs = [ pytestCheckHook pytest-cov numpy scipy ];

Can we patch out the usage of pytest-cov?
