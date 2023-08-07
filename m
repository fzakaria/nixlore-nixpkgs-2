From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpdf2: init at 2.6.0
Date: Mon, 07 Aug 2023 20:08:21 +0000
Message-ID: <207098.rc1286340244@nixpkgs.nixlore.dev>
In-Reply-To: <207098.patch.55dc3ccf885b@nixpkgs.nixlore.dev>
References: <207098@nixpkgs.nixlore.dev> <207098.patch.55dc3ccf885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207098#discussion_r1286340244
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-O7GfowpbHXb9FHCkdGTeXgqkzBynKWE/3RB2gXrv/kM=";
> +  };
> +
> +  propagatedBuildInputs = [ defusedxml pillow fonttools ];
> +
> +  doCheck = false;

```suggestion
  # please comment why
  doCheck = false;
```
