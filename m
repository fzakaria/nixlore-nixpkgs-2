From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 16:31:28 +0000
Message-ID: <165978.rc836625310@nixpkgs.nixlore.dev>
In-Reply-To: <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.patch.ed47d92c53de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836625310
X-GitHub-Login: jtojnar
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

I do not see why this should not be used for package maintainers if Thomas wanted to do so. I would suspect most people who have not yet switched to teams for their package collections are just too busy to carry that out.
