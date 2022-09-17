From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Sat, 17 Sep 2022 20:19:38 +0000
Message-ID: <186316.rc973624535@nixpkgs.nixlore.dev>
In-Reply-To: <186316.patch.acb22bd9f04d@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.patch.acb22bd9f04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r973624535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/generate.sh b/pkgs/servers/matrix-appservice-discord/generate.sh
> @@ -1,17 +0,0 @@
> [...]
> -fi
> -
> -SRC_REPO="https://raw.githubusercontent.com/Half-Shot/matrix-appservice-discord/$1"
> -
> -wget "$SRC_REPO/package.json" -O package.json
> -wget "$SRC_REPO/yarn.lock" -O yarn.lock
> -yarn2nix --lockfile=yarn.lock > yarn-dependencies.nix
> -rm yarn.lock

Please keep that
