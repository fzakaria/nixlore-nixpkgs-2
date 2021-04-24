From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lefthook: 0.7.2 -> 0.7.3
Date: Sat, 24 Apr 2021 14:18:09 +0000
Message-ID: <120346.rc619665051@nixpkgs.nixlore.dev>
In-Reply-To: <120346.rc619350283@nixpkgs.nixlore.dev>
References: <120346@nixpkgs.nixlore.dev> <120346.rc619350283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120346#discussion_r619665051
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5950,9 +5950,7 @@ in
>    lbreakout2 = callPackage ../games/lbreakout2 { };
>  
>    lefthook = callPackage ../applications/version-management/git-and-tools/lefthook {
> -    # Please use empty attrset once upstream bugs have been fixed
> -    # https://github.com/Arkweid/lefthook/issues/151
> -    buildGoModule = buildGo114Module;
> +    buildGoModule = buildGoModule;

Indeed :D This happens if one rushes through getting the PR ready on the train via SSH on a mobile :D
