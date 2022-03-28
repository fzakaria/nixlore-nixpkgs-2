From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 13:56:59 +0000
Message-ID: <165978.rc836460331@nixpkgs.nixlore.dev>
In-Reply-To: <165978.rc836423906@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.rc836423906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836460331
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -87,6 +142,63 @@ with lib.maintainers; {
> [...]
> +
> +  # Dummy group for the "everyone else" section
> +  feature-freeze-everyone-else = {
> +    members = [ ];
> +    featureFreezeGithubTeams = [
> +      "nixpkgs-committers"
> +      "release-engineers"
> +    ];

Why not? Having a list gives us more flexibility for future changes.
