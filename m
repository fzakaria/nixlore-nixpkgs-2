From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Mon, 17 May 2021 16:49:22 +0000
Message-ID: <123180.rc633696279@nixpkgs.nixlore.dev>
In-Reply-To: <123180.rc633614063@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.rc633614063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r633696279
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,104 @@
> [...]
> +, symlinkJoin
> +, runCommandLocal
> +, makeWrapper
> +, coreutils
> +, scalingFactor ? 2
> +}:
> +let
> +  version = "2011-09-06";

it is the latest release that can be acquired from the website ... the quite recent commits are in a attached mercurial repository and I will look into bumping the version again when I had time to test them.
