From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uniffi-bindgen: 0.17.0 -> 0.19.3
Date: Fri, 22 Jul 2022 22:19:25 +0000
Message-ID: <182193.rc928022670@nixpkgs.nixlore.dev>
In-Reply-To: <182193.patch.a070b2e8737b@nixpkgs.nixlore.dev>
References: <182193@nixpkgs.nixlore.dev> <182193.patch.a070b2e8737b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182193#discussion_r928022670
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/uniffi-bindgen/update.sh b/pkgs/development/tools/uniffi-bindgen/update.sh
> @@ -0,0 +1,35 @@
> [...]
> +#! nix-shell -p nix cargo rsync nix-update
> +#! nix-shell -i bash
> +
> +set -euo pipefail
> +
> +if [[ -z "${UPDATE_NIX_ATTR_PATH+x}" ]]; then
> +    echo "Error: run the following command from nixpkgs root:" >&2
> +    echo "  nix-shell maintainers/scripts/update.nix --argstr package <package name>" >&2

```suggestion
    echo "  nix-shell maintainers/scripts/update.nix --argstr package uniffi-bindgen" >&2
```
