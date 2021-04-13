From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Tue, 13 Apr 2021 05:59:12 +0000
Message-ID: <113185.rc612150591@nixpkgs.nixlore.dev>
In-Reply-To: <113185.rc611680729@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.rc611680729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r612150591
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

> I don't think we need a VM for this check.

Is there another way to spawn the service and check that it's running?
