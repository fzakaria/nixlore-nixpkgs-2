From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 16:32:19 +0000
Message-ID: <165978.rc836626090@nixpkgs.nixlore.dev>
In-Reply-To: <165978.rc836625310@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.rc836625310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836626090
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -255,7 +472,54 @@ with lib.maintainers; {
> [...]
> +  qt-kde = {
> +    members = [
> +      ttuegel
> +    ];
> +    githubTeams = [
> +      "qt-kde"
> +    ];
> +    scope = "Team for feature-freeze-teams.pl, not to be used as package maintainers!";

I had similar concerns about the wording. https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836402127
