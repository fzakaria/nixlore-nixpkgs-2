From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add update script
Date: Fri, 28 Aug 2020 11:16:44 +0000
Message-ID: <96366.rc479147860@nixpkgs.nixlore.dev>
In-Reply-To: <96366.patch.35bae9082596@nixpkgs.nixlore.dev>
References: <96366@nixpkgs.nixlore.dev> <96366.patch.35bae9082596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96366#discussion_r479147860
X-GitHub-Login: Ma27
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

`CRATE` I assume? ;)
