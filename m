From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.dvc, dvc, dvc-with-remotes: move to python-modules since dvclive depends on it
Date: Fri, 04 Aug 2023 00:21:06 +0000
Message-ID: <247019.rc1283843453@nixpkgs.nixlore.dev>
In-Reply-To: <247019.patch.a230b18ebed7@nixpkgs.nixlore.dev>
References: <247019@nixpkgs.nixlore.dev> <247019.patch.a230b18ebed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247019#discussion_r1283843453
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
> @@ -1,14 +1,59 @@
> [...]
> +, tqdm
> +, typing-extensions
> +, voluptuous
> +, zc_lockfile
>  , enableGoogle ? false
>  , enableAWS ? false
>  , enableAzure ? false
>  , enableSSH ? false

We can leave these for applications, but how about setting optional-dependencies for libraries?
