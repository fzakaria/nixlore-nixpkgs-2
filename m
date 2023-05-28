From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-search-results: init at 2.4.2
Date: Sun, 28 May 2023 17:57:15 +0000
Message-ID: <232424.rc1208613885@nixpkgs.nixlore.dev>
In-Reply-To: <232424.patch.e4bee97bdd8b@nixpkgs.nixlore.dev>
References: <232424@nixpkgs.nixlore.dev> <232424.patch.e4bee97bdd8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232424#discussion_r1208613885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-search-results/default.nix b/pkgs/development/python-modules/google-search-results/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "2.4.2";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = builtins.replaceStrings [ "-" ] [ "_" ] pname;

```suggestion
    pname = "google_search_results";
    inherit version;
```
