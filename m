From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Wed, 12 May 2021 11:57:32 +0000
Message-ID: <122670.rc630973851@nixpkgs.nixlore.dev>
In-Reply-To: <122670.patch.ff1cc8bae6b8@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.patch.ff1cc8bae6b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r630973851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttp/templates.nix b/pkgs/development/python-modules/ttp/templates.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "ttp_templates";
> +  version = "0.1.1";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "ttp_templates";
    inherit version;
```
