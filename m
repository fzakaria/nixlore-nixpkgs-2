From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: init at 0.4.0
Date: Thu, 27 Jul 2023 03:10:04 +0000
Message-ID: <245476.rc1275683918@nixpkgs.nixlore.dev>
In-Reply-To: <245476@nixpkgs.nixlore.dev>
References: <245476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245476#discussion_r1275683918
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin-catwalk/default.nix b/pkgs/development/python-modules/catppuccin-catwalk/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  # upstream does not have testing
> +  doCheck = false;
> +

```suggestion

  pythonImports = [
    "catwalk"
  ];

```
This is not a library, but `pythonImportsCheck` should provide a simple test.
