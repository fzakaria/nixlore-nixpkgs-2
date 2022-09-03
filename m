From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add albumentations, qudida, grad-cam, and ttach
Date: Sat, 03 Sep 2022 20:24:51 +0000
Message-ID: <165715.rc962198569@nixpkgs.nixlore.dev>
In-Reply-To: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev> <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715#discussion_r962198569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttach/default.nix b/pkgs/development/python-modules/ttach/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ttach";
> +  version = "0.0.3";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "EgxN2IH+sOnI3WOxVPJlWJHD4gaJtoqU0WK/1VV7y0g=";
> +  };
> +  checkInputs = [ pytest pytorch ];

```suggestion
  version = "0.0.3";

  src = fetchPypi {
    inherit pname version;
    sha256 = "EgxN2IH+sOnI3WOxVPJlWJHD4gaJtoqU0WK/1VV7y0g=";
  };

  checkInputs = [ pytestCheckHook ];

```
