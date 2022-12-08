From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gazelle-origin: init at 3.0.0
Date: Thu, 08 Dec 2022 08:35:00 +0000
Message-ID: <203542.rc1043065068@nixpkgs.nixlore.dev>
In-Reply-To: <203542.patch.3e0afdc59681@nixpkgs.nixlore.dev>
References: <203542@nixpkgs.nixlore.dev> <203542.patch.3e0afdc59681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203542#discussion_r1043065068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bencoder/default.nix b/pkgs/development/python-modules/bencoder/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-rENvM/3X51stkFdJHSq+77VjHvsTyBNAPbCtsRq1L8I=";
> +  };
> +
> +  buildInputs = with python3Packages; [ setuptools ];

```suggestion
  buildInputs = [ setuptools ];
```
Please add setuptools to inputs. Also this is likely nativeBuildInputs
