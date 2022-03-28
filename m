From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 13:57:38 +0000
Message-ID: <165978.rc836460993@nixpkgs.nixlore.dev>
In-Reply-To: <165978.rc836402127@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.rc836402127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836460993
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -56,11 +62,29 @@ with lib.maintainers; {
> [...]
>    };
>  
> +  blockchains = {
> +    members = [
> +      mmahut
> +      RaghavSood
> +    ];
> +    scope = "Team for feature-freeze-teams.pl, not to be used as package maintainers!";

Setting someone else as maintainer without their approval is a big no-no anyway, so I don't see the problem.
