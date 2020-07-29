From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Wed, 29 Jul 2020 04:40:16 +0000
Message-ID: <94125.rc462033777@nixpkgs.nixlore.dev>
In-Reply-To: <94125.patch.4d4b0163de2f@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev> <94125.patch.4d4b0163de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#discussion_r462033777
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27241,4 +27241,6 @@ in
>    gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
>  
>    navidrome = callPackage ../servers/misc/navidrome {};
> +
> +  apple-color-emoji = callPackage ../data/fonts/apple-color-emoji {};

Not an issue per se, but all-packages.nix once had a rough structure & sorting. I'd personally move it to the start of `### DATA` to the bulk of other `/data/*` stuff, sorted alphabetically. But this structure isn't required from what I know.
