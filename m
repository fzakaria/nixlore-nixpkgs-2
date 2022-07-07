From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Thu, 07 Jul 2022 21:49:23 +0000
Message-ID: <176701.rc916306509@nixpkgs.nixlore.dev>
In-Reply-To: <176701.rc916255679@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.rc916255679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r916306509
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/update.sh b/pkgs/servers/adguardhome/update.sh
> @@ -8,15 +8,21 @@ set -euo pipefail
>  dirname="$(dirname "$0")"
>  bins="$dirname/bins.nix"
>  
> -latest_release=$(curl --silent https://api.github.com/repos/AdguardTeam/AdGuardHome/releases/latest)
> +latest_release=$(curl --silent "https://api.github.com/repos/AdguardTeam/AdGuardHome/releases/latest")

True, I've changed that out of habit, as I've made some mistakes with curl and non-quoted URLs. 

Should I revert it? I wouldn't mind to do that.
