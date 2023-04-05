From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm-lock-export: init at 0.4.0
Date: Wed, 05 Apr 2023 23:09:36 +0000
Message-ID: <224216.rc1159111636@nixpkgs.nixlore.dev>
In-Reply-To: <224216.patch.ffcfd3faa5a9@nixpkgs.nixlore.dev>
References: <224216@nixpkgs.nixlore.dev> <224216.patch.ffcfd3faa5a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224216#discussion_r1159111636
X-GitHub-Login: SuperSandro2000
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

```suggestion
set -eou pipefail
```
