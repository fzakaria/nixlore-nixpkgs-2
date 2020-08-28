From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add update script
Date: Fri, 28 Aug 2020 11:44:48 +0000
Message-ID: <96366.rc479181484@nixpkgs.nixlore.dev>
In-Reply-To: <96366.rc479147860@nixpkgs.nixlore.dev>
References: <96366@nixpkgs.nixlore.dev> <96366.rc479147860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96366#discussion_r479181484
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-rust-crates b/maintainers/scripts/update-rust-crates
> @@ -0,0 +1,15 @@
> [...]
> +#!nix-shell -i bash -p common-updater-scripts curl jq
> +
> +set -euf -o pipefail
> +
> +echo "args: '$@'"
> +
> +if [ $# -ne 1 ]; then
> +   echo "Usage: $0 CREATE"

Yep.
