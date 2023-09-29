From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 29 Sep 2023 12:29:00 +0000
Message-ID: <256638.rc1341306103@nixpkgs.nixlore.dev>
In-Reply-To: <256638.r1650682980@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.r1650682980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1341306103
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-bchfs.sh b/pkgs/os-specific/linux/kernel/update-bchfs.sh
> @@ -0,0 +1,14 @@
> [...]
> +VERSION=6.5
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +COMMIT=$(git ls-remote $URL_BASE HEAD | awk '{ print $1; }')
> +
> +URL="$URL_BASE/rawdiff/?id=${COMMIT}&id2=v${VERSION}"
> +

Please add the date to the update script. See https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-1740806870
