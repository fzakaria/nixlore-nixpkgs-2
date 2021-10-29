From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update lemmy UI
Date: Fri, 29 Oct 2021 10:12:40 +0000
Message-ID: <143611.rc739109766@nixpkgs.nixlore.dev>
In-Reply-To: <143611.patch.75222dc55e2f@nixpkgs.nixlore.dev>
References: <143611@nixpkgs.nixlore.dev> <143611.patch.75222dc55e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143611#discussion_r739109766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/update.sh b/pkgs/servers/web-apps/lemmy/update.sh
> @@ -0,0 +1,43 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i oil -p jq sd nix-prefetch-github ripgrep moreutils

Why is this oil and not bash like most other update scripts? Does oil even work on r-ryantm? Is it avoidable to download oil?

Also can we use for the same reason sed and grep?
