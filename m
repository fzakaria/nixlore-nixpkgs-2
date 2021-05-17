From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Mon, 17 May 2021 15:44:22 +0000
Message-ID: <123180.rc633647677@nixpkgs.nixlore.dev>
In-Reply-To: <123180.rc633606448@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.rc633606448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r633647677
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,104 @@
> [...]
> +, libmysqlclient
> +, gnumake
> +, wxGTK
> +, symlinkJoin
> +, runCommandLocal
> +, makeWrapper
> +, coreutils
> +, scalingFactor ? 2

well 2 is still acceptable if your screen resolution is 1024x768 or above but 1 is unreadable on 4k monitors (which while it isn't the default is still going to affect a growing number of potential users)
