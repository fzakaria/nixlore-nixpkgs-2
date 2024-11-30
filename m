From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beeref: init at 0.2.0, python3Packages.rectangle-packer: init at 2.0.1
Date: Sat, 30 Nov 2024 17:31:44 +0000
Message-ID: <195301.rc1864372020@nixpkgs.nixlore.dev>
In-Reply-To: <195301.patch.d032789d26c5@nixpkgs.nixlore.dev>
References: <195301@nixpkgs.nixlore.dev> <195301.patch.d032789d26c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195301#discussion_r1864372020
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-3Y5wGE0q+KGV1WjgwsPMGX8MlMKkd0dUEeXql4xnsn0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cython
> +  ];

```suggestion
  version = "2.0.2";

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-NORQApJV9ybEqObpOaGMrVh58Nn+WIwYeP6FyHLcvkE=";
  };

  propagatedBuildInputs = [
    cython_0
  ];
```
