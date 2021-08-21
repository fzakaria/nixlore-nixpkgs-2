From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 21 Aug 2021 15:45:16 +0000
Message-ID: <132900.rc693369548@nixpkgs.nixlore.dev>
In-Reply-To: <132900.patch.f3ddf4fd715c@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev> <132900.patch.f3ddf4fd715c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#discussion_r693369548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "tubes";
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    pname = "Tubes";
> +    inherit version;
> +    sha256 = "sha256:0sg1gg2002h1xsgxigznr1zk1skwmhss72dzk6iysb9k9kdgymcd";

```suggestion
    sha256 = "0sg1gg2002h1xsgxigznr1zk1skwmhss72dzk6iysb9k9kdgymcd";
```
