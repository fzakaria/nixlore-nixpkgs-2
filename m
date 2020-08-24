From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 16:42:41 +0000
Message-ID: <96151.rc475750449@nixpkgs.nixlore.dev>
In-Reply-To: <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev> <96151.patch.1a173275016b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#discussion_r475750449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7828,6 +7828,8 @@ in {
>  
>    userpath = callPackage ../development/python-modules/userpath { };
>  
> +  pipx = callPackage ../development/python-modules/pipx { };
> +

please attempt to sort it, this prevent collisions with other PRs which do the same, and it makes the status of `python-modules` a little more readible
