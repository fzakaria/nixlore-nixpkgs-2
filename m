From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 2.3.1 -> 3.0.2
Date: Tue, 03 Oct 2023 23:54:47 +0000
Message-ID: <258567.rc1344886480@nixpkgs.nixlore.dev>
In-Reply-To: <258567.patch.c4f2f4530cb9@nixpkgs.nixlore.dev>
References: <258567@nixpkgs.nixlore.dev> <258567.patch.c4f2f4530cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258567#discussion_r1344886480
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
> @@ -24,22 +24,24 @@
> [...]
>      owner = "news-flash";
>      repo = "news_flash_gtk";
>      rev = "refs/tags/v.${finalAttrs.version}";
> -    sha256 = "sha256-JUAlDc2mp8M0vjiWcDoyBw/sKCmd4J8e9wEwZoiW0AE=";
> +    sha256 = "sha256-tJKr2bGkdpEb+25eN0ZfHhEDl5Zdf8fdaC/rNMbH8Ws=";
>    };
>  
> +  cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";

We shouldn't need this `cargoHash` using `cargoDeps` and the lock file, but other than that - this looks good to merge once #227588 is in!
