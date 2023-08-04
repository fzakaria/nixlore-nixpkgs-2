From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.dvc, dvc, dvc-with-remotes: move to python-modules since dvclive depends on it
Date: Fri, 04 Aug 2023 00:55:48 +0000
Message-ID: <247019.rc1283863185@nixpkgs.nixlore.dev>
In-Reply-To: <247019.rc1283843453@nixpkgs.nixlore.dev>
References: <247019@nixpkgs.nixlore.dev> <247019.rc1283843453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247019#discussion_r1283863185
X-GitHub-Login: tjni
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

You're absolutely right, I missed that. Let me update it some more.
