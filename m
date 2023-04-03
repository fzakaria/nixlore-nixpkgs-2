From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Mon, 03 Apr 2023 00:33:12 +0000
Message-ID: <224152.rc1155403338@nixpkgs.nixlore.dev>
In-Reply-To: <224152.rc1155191142@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev> <224152.rc1155191142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#discussion_r1155403338
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/updater.sh b/pkgs/servers/sunshine/updater.sh
> @@ -0,0 +1,24 @@
> [...]
> +
> +set -euo pipefail
> +pushd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +owner="LizardByte"
> +repo="sunshine"
> +version=`curl -s "https://api.github.com/repos/$owner/$repo/tags" | jq -r .[0].name | grep -oP "^v\K.*"`
> +url="https://raw.githubusercontent.com/$owner/$repo/v$version/"

Done.
