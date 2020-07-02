From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 11:56:32 +0000
Message-ID: <91342.rc448948005@nixpkgs.nixlore.dev>
In-Reply-To: <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r448948005
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  cargoSha256 = "131bvf35q5n65mq6zws1rp5fn2qkfwfg9sbxi5y6if24n8fpdz4m";
> +
> +  sourceRoot = "source/bindings/python";
> +
> +  nativeBuildInputs = [
> +    maturin
> +    pip
> +    python

```suggestion
```
I don't think python needs repeated in nativeBuild & propagatedBuild? Should be accessible in both phases, I think?
