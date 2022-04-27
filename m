From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Wed, 27 Apr 2022 15:04:45 +0000
Message-ID: <170618.rc859915262@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.76fbad7ba64d@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.76fbad7ba64d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r859915262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontmake/default.nix b/pkgs/development/python-modules/fontmake/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "3.3.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "lD7MvZdr9CeWdoZtD3+8stVJTeQN5/AQ4miA/I2TFoE=";
> +    extension = "zip";
> +  };
> +

```suggestion

  nativeBuildInputs = [ setuptools-scm ];

```
