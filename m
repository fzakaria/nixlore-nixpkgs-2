From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 16:11:23 +0000
Message-ID: <91342.rc449125014@nixpkgs.nixlore.dev>
In-Reply-To: <91342.rc449070016@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.rc449070016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r449125014
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +      --replace "tokenizers-python" "tokenizers"
> +  '';
> +
> +  buildPhase = ''
> +    maturin build --release --manylinux off
> +  '';
> +
> +  installPhase = ''

Works for me! Fixed.
