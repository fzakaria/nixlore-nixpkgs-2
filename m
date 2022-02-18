From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Fri, 18 Feb 2022 16:30:30 +0000
Message-ID: <160441.rc810157269@nixpkgs.nixlore.dev>
In-Reply-To: <160441.patch.00dc6dd7e730@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev> <160441.patch.00dc6dd7e730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#discussion_r810157269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pythonImportsCheck = [ "ffcv" ];
> +
> +  disabledTestPaths = [
> +    # Requires webdataset, which is not packaged at the time of writing (2022-02-16).
> +    "tests/test_webdataset.py"
> +  ];
> +
> +  # See https://discourse.nixos.org/t/packaging-a-python-library-with-c-distutils-extension/17732?u=samuela.

```suggestion
  # See https://discourse.nixos.org/t/packaging-a-python-library-with-c-distutils-extension/17732.
```
