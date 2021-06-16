From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.selectors34: drop
Date: Wed, 16 Jun 2021 06:57:56 +0000
Message-ID: <124897.rc652402846@nixpkgs.nixlore.dev>
In-Reply-To: <124897.rc652270953@nixpkgs.nixlore.dev>
References: <124897@nixpkgs.nixlore.dev> <124897.rc652270953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124897#discussion_r652402846
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -6,9 +6,9 @@ let
>    # Removing recurseForDerivation prevents derivations of aliased attribute
>    # set to appear while listing all the packages available.
>    removeRecurseForDerivations = alias: with lib;

fomatting undone
