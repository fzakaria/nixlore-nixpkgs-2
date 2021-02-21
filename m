From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: 6.1.2 -> 6.2.2
Date: Sun, 21 Feb 2021 04:05:21 +0000
Message-ID: <113382.c782792875@nixpkgs.nixlore.dev>
In-Reply-To: <113382@nixpkgs.nixlore.dev>
References: <113382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113382#issuecomment-782792875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change LGTM
> 
> I don't have enough disk space to test 😬
> 
> ```
> [0/53329 built, 16/0/24479 copied (23.0/150767.6 MiB), 28.7/78198.2 MiB DL]
> error: interrupted by the user
> ```

We usually don't rebuild all packages in a mass rebuild (5000+ rebuilds). You can cherry pick packages like home-assistant or any other more complicated package and only build it with ``-p``.
