From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update lemmy UI
Date: Fri, 29 Oct 2021 12:20:10 +0000
Message-ID: <143611.rc739185184@nixpkgs.nixlore.dev>
In-Reply-To: <143611.rc739109766@nixpkgs.nixlore.dev>
References: <143611@nixpkgs.nixlore.dev> <143611.rc739109766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143611#discussion_r739185184
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/update.sh b/pkgs/servers/web-apps/lemmy/update.sh
> @@ -0,0 +1,43 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i oil -p jq sd nix-prefetch-github ripgrep moreutils

I'm testing out oil more to see if there are potential drawbacks/problems with it that we should be aware.
I don't know if it runs on the ryan bot, that is a good question.
Regarding rg vs grep and sed vs sd, I think it makes the code easier to read. If we don't stop the madness of using those horrible tools at some point, it will never change.
