From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snakemake: 6.0.5 -> 6.5.0
Date: Thu, 24 Jun 2021 08:55:41 +0000
Message-ID: <127829.rc657760065@nixpkgs.nixlore.dev>
In-Reply-To: <127829.patch.b8e7504c2b8f@nixpkgs.nixlore.dev>
References: <127829@nixpkgs.nixlore.dev> <127829.patch.b8e7504c2b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127829#discussion_r657760065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connection-pool/default.nix b/pkgs/development/python-modules/connection-pool/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchPypi
> +, isPy3k
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "connection-pool";
> +  version = "0.0.3";
> +  disabled = !isPy3k;

```suggestion
```
No longer required after python2 split.
