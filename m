From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Sat, 17 Apr 2021 15:40:17 +0000
Message-ID: <119454.rc615269236@nixpkgs.nixlore.dev>
In-Reply-To: <119454.rc615006993@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.rc615006993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r615269236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/update.sh b/pkgs/applications/networking/instant-messengers/mikutter/update.sh
> @@ -0,0 +1,51 @@
> [...]
> +        echo "[ERROR] Please run the following instead:" >&2
> +        echo >&2
> +        echo "    % nix-shell maintainers/scripts/update.nix --argstr path mikutter" >&2
> +        exit 1
> +    fi
> +
> +    latestVer="$(queryLatestVersion)"
> +    if [[ "$currentVer" == "$latestVer" ]]; then

I thought I already have shellcheck remembered but I don't.
