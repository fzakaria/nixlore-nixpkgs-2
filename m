From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 15:33:12 +0000
Message-ID: <253711.rc1318788654@nixpkgs.nixlore.dev>
In-Reply-To: <253711.r1615723936@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.r1615723936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1318788654
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_gzip/default.nix b/pkgs/development/python-modules/indexed_gzip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  buildInputs = [ zlib ];
> +
> +  checkInputs = [ pytest-runner numpy ];
> +
> +  doCheck = false; # unclear cause of errors

```suggestion

```
