From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubes: init at 0.2.0
Date: Sat, 07 Aug 2021 10:41:55 +0000
Message-ID: <132944.rc684617292@nixpkgs.nixlore.dev>
In-Reply-To: <132944.patch.6b44ecc27612@nixpkgs.nixlore.dev>
References: <132944@nixpkgs.nixlore.dev> <132944.patch.6b44ecc27612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132944#discussion_r684617292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Tubes";
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    pname = "Tubes";
    inherit version;
```
