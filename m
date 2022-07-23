From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: 1.6.1 -> 1.7
Date: Sat, 23 Jul 2022 15:44:31 +0000
Message-ID: <182511.rc928136739@nixpkgs.nixlore.dev>
In-Reply-To: <182511.rc928068500@nixpkgs.nixlore.dev>
References: <182511@nixpkgs.nixlore.dev> <182511.rc928068500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182511#discussion_r928136739
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -14,34 +14,22 @@
> [...]
> -      url = "https://github.com/FeralInteractive/gamemode/commit/b29aa903ce5acc9141cfd3960c98ccb047eca872.patch";
> -      sha256 = "LwBzBJQ7dfm2mFVSOSPjJP+skgV5N6h77i66L1Sq+ZM=";
> -    })
> -
>      # Add @libraryPath@ template variable to fix loading the PRELOAD library
>      ./preload-nix-workaround.patch
> +    # Do not install systemd sysusers configuration
> +    ./no-install-systemd-sysusers.patch

I'm not exactly sure how to approach the process of adding a group, giving it appropriate permissions and then somehow prompt the user to add themselves to it, so I'll leave this part as-is.
