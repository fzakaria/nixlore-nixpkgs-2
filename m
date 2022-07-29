From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.doit: 0.35.0 -> 0.36.0
Date: Fri, 29 Jul 2022 18:26:18 +0000
Message-ID: <183087.rc933523826@nixpkgs.nixlore.dev>
In-Reply-To: <183087.patch.103a3daad7e2@nixpkgs.nixlore.dev>
References: <183087@nixpkgs.nixlore.dev> <183087.patch.103a3daad7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183087#discussion_r933523826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doit-py/default.nix b/pkgs/development/python-modules/doit-py/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Nhiut48tKRXbpydt4E/BeuLPMCkgV2kQz/MS6iWKhyI=";
> +  };
> +
> +  buildInputs = [

```suggestion
  propagatedBuildInputs = [
```
