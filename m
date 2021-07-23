From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Fri, 23 Jul 2021 16:59:14 +0000
Message-ID: <103560.rc675708120@nixpkgs.nixlore.dev>
In-Reply-To: <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r675708120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/update.sh b/pkgs/applications/editors/jupyter-kernels/clojupyter/update.sh
> @@ -0,0 +1,16 @@
> +#! /bin/sh
> +
> +### To update clj2nix
> +# $ nix-prefetch-github hlolli clj2nix
> +
> +nix-shell  --run "clj2nix deps.edn deps.nix" -E '

```suggestion
nix-shell --run "clj2nix deps.edn deps.nix" -E '
```
