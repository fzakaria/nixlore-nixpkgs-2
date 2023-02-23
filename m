From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.39.0 -> 0.40.0
Date: Thu, 23 Feb 2023 11:08:46 +0000
Message-ID: <217672.rc1115526214@nixpkgs.nixlore.dev>
In-Reply-To: <217672.patch.19f12c7d3ad8@nixpkgs.nixlore.dev>
References: <217672@nixpkgs.nixlore.dev> <217672.patch.19f12c7d3ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217672#discussion_r1115526214
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/update.sh b/pkgs/applications/networking/cluster/fluxcd/update.sh
> @@ -38,7 +38,9 @@ if [ ! "$OLD_VERSION" = "$LATEST_VERSION" ]; then
>      if [ $# -eq 1 ] && [ "$1" = "git" ]; then
>          git switch -c "package-fluxcd-${LATEST_VERSION}"
>          git add "$FLUXCD_PATH"/default.nix
> -        git commit -m "fluxcd: ${OLD_VERSION} -> ${LATEST_VERSION}"
> +        git commit -m "fluxcd: ${OLD_VERSION} -> ${LATEST_VERSION}
> +
> +Release: https://github.com/fluxcd/flux2/releases/tag/v${LATEST_VERSION}"

Missing # here to mark as comment?
