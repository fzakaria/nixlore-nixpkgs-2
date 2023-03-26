From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 26 Mar 2023 14:49:16 +0000
Message-ID: <153072.rc1148572309@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc1148549586@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc1148549586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r1148572309
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -7,7 +7,7 @@ let
>    # to appear while listing all the packages available.
>    removeRecurseForDerivations = alias: with lib;
>      if alias.recurseForDerivations or false
> -    then removeAttrs alias ["recurseForDerivations"]

Oops, accidentally formatted the file while fixing a merge conflict, I undid all the formatting.
