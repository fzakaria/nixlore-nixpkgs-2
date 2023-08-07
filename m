From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyg4ometry: init at 1.0.2
Date: Mon, 07 Aug 2023 23:03:09 +0000
Message-ID: <188437.rc1286446535@nixpkgs.nixlore.dev>
In-Reply-To: <188437.patch.e6680affe9ad@nixpkgs.nixlore.dev>
References: <188437@nixpkgs.nixlore.dev> <188437.patch.e6680affe9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188437#discussion_r1286446535
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyg4ometry/default.nix b/pkgs/development/python-modules/pyg4ometry/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  pname = "pyg4ometry";
> +  version = "1.0.2";
> +  format = "pyproject";
> +
> +  src = fetchFromBitbucket {
> +    owner = "jairhul";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
