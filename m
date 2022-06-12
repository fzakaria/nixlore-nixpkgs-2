From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Sun, 12 Jun 2022 05:25:45 +0000
Message-ID: <177358.rc895101893@nixpkgs.nixlore.dev>
In-Reply-To: <177358.patch.fd2bcd5171e5@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.patch.fd2bcd5171e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r895101893
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-pyyaml/default.nix b/pkgs/development/python-modules/types-pyyaml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "types-PyYAML";
> +  version = "6.0.8";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "types-PyYAML";
    inherit version;
```
