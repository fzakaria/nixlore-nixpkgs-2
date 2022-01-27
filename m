From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jurigged: init at 0.4.1
Date: Thu, 27 Jan 2022 12:11:13 +0000
Message-ID: <156598.rc793544239@nixpkgs.nixlore.dev>
In-Reply-To: <156598.patch.55591f4b1413@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev> <156598.patch.55591f4b1413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598#discussion_r793544239
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codefind/default.nix b/pkgs/development/python-modules/codefind/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-VmcFA2G/YBolMDGyQ30Wt9gssPoOdW2T5UjHs1zm+RA=";
> +  };
> +
> +  buildInputs = [ poetry-core ];

```suggestion
  nativeBuildInputs = [ poetry-core ];
```
