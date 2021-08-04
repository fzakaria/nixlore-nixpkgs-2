From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add prettier plugin
Date: Wed, 04 Aug 2021 17:34:08 +0000
Message-ID: <132503.rc682822542@nixpkgs.nixlore.dev>
In-Reply-To: <132503.patch.e7bb6696cb26@nixpkgs.nixlore.dev>
References: <132503@nixpkgs.nixlore.dev> <132503.patch.e7bb6696cb26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132503#discussion_r682822542
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -194,6 +196,9 @@
>  , "postcss"
>  , "postcss-cli"
>  , "prettier"
> +, "prettier_d_slim"

This should work fine as it's a command line tool.

```console
❯ nix-build -A 'nodePackages.prettier_d_slim'
❯ result/bin/prettier_d_slim status
Not running
```
