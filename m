From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/stdenv on powerpc64-linux (big-endian)
Date: Sat, 27 Jan 2024 09:30:07 +0000
Message-ID: <253715.c1913093153@nixpkgs.nixlore.dev>
In-Reply-To: <253715@nixpkgs.nixlore.dev>
References: <253715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253715#issuecomment-1913093153
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Different platform: powerpc64 vs powerpc64le
2) Code responsible for that is not here: https://github.com/NixOS/nix/blob/b83a2fb6dd58ac1648812a71c1eeda33672476d4/flake.nix#L262
3) My end desire in this ticket is for
    ```
    $ nix-build -A hello
    error: evaluation aborted with the following error message: 'unsupported platform for the pure Linux stdenv'
    ```
    to work (which afaik already works for powerpc64le)
