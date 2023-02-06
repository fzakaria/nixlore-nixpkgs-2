From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 06 Feb 2023 12:15:25 +0000
Message-ID: <197613.rc1097303248@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1096828051@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1096828051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1097303248
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -1,8 +1,18 @@
> [...]
> +, fetchYarnDeps
> +, fixup_yarn_lock
> +, pkg-config
> +, nodejs
> +, yarn
> +, nodePackages
> +, python3
> +, terraform

done :)
