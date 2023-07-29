From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pgvector: 0.1.8 -> 0.2.0
Date: Sat, 29 Jul 2023 15:22:35 +0000
Message-ID: <246062.rc1278313622@nixpkgs.nixlore.dev>
In-Reply-To: <246062.patch.e5471a542458@nixpkgs.nixlore.dev>
References: <246062@nixpkgs.nixlore.dev> <246062.patch.e5471a542458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246062#discussion_r1278313622
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pgvector";
> -  version = "0.1.8";
> +  version = "0.2.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```

Doesn't matter much, but as the changelog explicitly mentions it.
