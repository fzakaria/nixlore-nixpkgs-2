From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-web, schildichat-desktop: init at 1.9.0-sc.1
Date: Tue, 26 Oct 2021 13:33:46 +0000
Message-ID: <142662.rc736545749@nixpkgs.nixlore.dev>
In-Reply-To: <142662.rc736538447@nixpkgs.nixlore.dev>
References: <142662@nixpkgs.nixlore.dev> <142662.rc736538447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142662#discussion_r736545749
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/schildichat/update.sh b/pkgs/applications/networking/instant-messengers/schildichat/update.sh
> @@ -0,0 +1,35 @@
> [...]
> +  echo "Regenerates packaging data for the SchildiChat packages."
> +  echo "Usage: $0 [git release tag]"
> +  exit 1
> +fi
> +
> +version="$1"
> +
> +set -euo pipefail

This is intentional. If `"$1"` is not set, line 10 would fail.
