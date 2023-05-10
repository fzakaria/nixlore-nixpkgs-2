From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lmfit: init at 1.2.1
Date: Wed, 10 May 2023 23:36:03 +0000
Message-ID: <230865.rc1190476615@nixpkgs.nixlore.dev>
In-Reply-To: <230865.patch.ef9c36840a5f@nixpkgs.nixlore.dev>
References: <230865@nixpkgs.nixlore.dev> <230865.patch.ef9c36840a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230865#discussion_r1190476615
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-AM71vRRb+BtzYwt4kmrySyTxgFQh5iEcpYVYiqfMQVs=";
> +  };
> +
> +

```suggestion
```
