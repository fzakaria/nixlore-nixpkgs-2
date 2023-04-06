From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm-lock-export: init at 0.4.0
Date: Thu, 06 Apr 2023 08:17:54 +0000
Message-ID: <224216.rc1159447797@nixpkgs.nixlore.dev>
In-Reply-To: <224216.rc1159111636@nixpkgs.nixlore.dev>
References: <224216@nixpkgs.nixlore.dev> <224216.rc1159111636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224216#discussion_r1159447797
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/pnpm-lock-export/update.sh b/pkgs/development/web/pnpm-lock-export/update.sh
> @@ -0,0 +1,47 @@
> [...]
> +
> +if [[ $# -gt 1 || $1 == -* ]]; then
> +    echo "Regenerates packaging data for the pnpm-lock-export packages."
> +    echo "Usage: $0 [git release tag]"
> +    exit 1
> +fi
> +
> +set -x

It's already there, a few lines down, to avoid the error on `version=$1`.
