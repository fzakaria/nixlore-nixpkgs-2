From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 05:10:15 +0000
Message-ID: <91342.rc448752135@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc448724144@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc448724144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r448752135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  sourceRoot = "source/bindings/python";
> +
> +  nativeBuildInputs = [
> +    maturin
> +    pip
> +    python
> +    pythonRecompileBytecodeHook

oh, I was under that assumption as well, this time around. I would just remove it. I thought it was alright before. Awkward being both a rust and python package.
