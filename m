From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Tue, 13 Apr 2021 19:41:46 +0000
Message-ID: <113185.rc612727021@nixpkgs.nixlore.dev>
In-Reply-To: <113185.rc611680729@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.rc611680729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r612727021
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libreddit.nix b/nixos/tests/libreddit.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +{
> +  name = "libreddit";
> +  meta.maintainers = with maintainers; [ fab ];
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    { services.libreddit.enable = true; };

> Can we start it in the checkPhase easily?

I think the build sandbox doesn't allow to open any ports.
