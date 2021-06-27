From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: 0.6.11 -> 0.6.12
Date: Sun, 27 Jun 2021 15:42:11 +0000
Message-ID: <128265.rc659339972@nixpkgs.nixlore.dev>
In-Reply-To: <128265.patch.fb81b076729e@nixpkgs.nixlore.dev>
References: <128265@nixpkgs.nixlore.dev> <128265.patch.fb81b076729e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128265#discussion_r659339972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf3/default.nix b/pkgs/development/python-modules/pypdf3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "PyPDF3";
> +  version = "1.0.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "pypdf3";
  version = "1.0.5";

  src = fetchPypi {
  	pname = "PyPDF3";
    inherit version;
```
