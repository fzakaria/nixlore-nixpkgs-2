From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud.generate.sh: update script
Date: Fri, 21 Jul 2023 12:34:45 +0000
Message-ID: <244057.rc1270626784@nixpkgs.nixlore.dev>
In-Reply-To: <244057.patch.e44c5c07616e@nixpkgs.nixlore.dev>
References: <244057@nixpkgs.nixlore.dev> <244057.patch.e44c5c07616e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244057#discussion_r1270626784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
> @@ -1,14 +1,15 @@
> [...]
>  
>  set -e
>  set -u
>  set -o pipefail
>  set -x
>  
> -export NEXTCLOUD_VERSIONS=$(nix-instantiate --eval -E 'import ./nc-versions.nix {}' -A e)
> +echo "versions: $NEXTCLOUD_VERSIONS"

Do we now need to manually set this?
