From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Don't default to nogroup for the primary group of users.
Date: Tue, 10 Aug 2021 03:59:01 +0000
Message-ID: <133166.rc685672111@nixpkgs.nixlore.dev>
In-Reply-To: <133166.rc684810204@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev> <133166.rc684810204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166#discussion_r685672111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -402,14 +402,14 @@ in
>        fourstore = 42;
>        fourstorehttp = 43;
>        virtuoso = 44;
> -      #rtkit = 45; # unused
> +      rtkit = 45;

I don't think a a static uids and gids are linked together? Or where do you see that? Is there an error if you don't assign a static gid?
