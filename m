From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add update script
Date: Mon, 25 Sep 2023 18:19:14 +0000
Message-ID: <245211.rc1336241533@nixpkgs.nixlore.dev>
In-Reply-To: <245211.rc1335203667@nixpkgs.nixlore.dev>
References: <245211@nixpkgs.nixlore.dev> <245211.rc1335203667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245211#discussion_r1336241533
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/update.sh b/pkgs/applications/networking/instant-messengers/qq/update.sh
> @@ -0,0 +1,46 @@
> [...]
> +
> +sed -i -E -e "/_amd64.deb\";$/{N
> +s#hash = \".*\"#hash = \"$amd64_hash\"#
> +}" default.nix
> +
> +sed -i -E -e "/_arm64.deb\";$/{N
> +s#hash = \".*\"#hash = \"$arm64_hash\"#
> +}" default.nix

or, consider `common-updater-scripts`
