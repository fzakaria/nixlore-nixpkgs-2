From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustpython: init at unstable-2021-12-09
Date: Mon, 13 Dec 2021 05:54:09 +0000
Message-ID: <149748.rc767429668@nixpkgs.nixlore.dev>
In-Reply-To: <149748.patch.dbf7134d29c5@nixpkgs.nixlore.dev>
References: <149748@nixpkgs.nixlore.dev> <149748.patch.dbf7134d29c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149748#discussion_r767429668
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/rustpython/default.nix b/pkgs/development/interpreters/python/rustpython/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoBuildFlags = "--features=freeze-stdlib";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ SystemConfiguration ];
> +
> +  checkInputs = [ python3 ];
> +
> +  meta = with lib; {
> +    description = "Python 3 interpreter in Rust";

```suggestion
    description = "Python 3 interpreter written in Rust";
```
