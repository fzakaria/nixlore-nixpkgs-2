From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.0.272 -> 0.0.273; python310Packages.ruff-lsp: 0.0.32 -> 0.0.34
Date: Tue, 20 Jun 2023 20:26:44 +0000
Message-ID: <238813.rc1235792634@nixpkgs.nixlore.dev>
In-Reply-To: <238813.patch.b17fa9b7e7eb@nixpkgs.nixlore.dev>
References: <238813@nixpkgs.nixlore.dev> <238813.patch.b17fa9b7e7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238813#discussion_r1235792634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
> @@ -15,16 +16,25 @@
> [...]
>      inherit version;
>      pname = "ruff_lsp";
> -    hash = "sha256-n69Ibm+SFpjEkwPoYAJxVmmgtrRhzWh0PLfRe+iLxdo=";
> +    hash = "sha256-KKDkfTTKM7ZATRS7nZ2nKwCGauAhOHWGC8EDKt56HSc=";
>    };
>  
> +  patches = [
> +    # fix tests with ruff >= 0.0.273

```suggestion
    # fix tests with ruff >= 0.0.273
    # https://github.com/astral-sh/ruff-lsp/pull/164
```
