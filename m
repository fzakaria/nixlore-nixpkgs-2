From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Sun, 12 Jun 2022 21:21:08 +0000
Message-ID: <177331.rc895234779@nixpkgs.nixlore.dev>
In-Reply-To: <177331.patch.312078319cfc@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev> <177331.patch.312078319cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#discussion_r895234779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sil-q/default.nix b/pkgs/games/sil-q/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  sourceRoot = "source/src";
> +
> +  prePatch = ''
> +    # Allow usage of ANGBAND_PATH.
> +    substituteInPlace config.h --replace "#define FIXED_PATHS" ""
> +
> +    # Makefile.std has to be adapted in order to use ncurses.
> +    # It says so in its own comments.

```suggestion
    # change Makefile.std for ncurses according to its own comment
```
