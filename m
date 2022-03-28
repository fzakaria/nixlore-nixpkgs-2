From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 13:55:38 +0000
Message-ID: <165978.rc836458788@nixpkgs.nixlore.dev>
In-Reply-To: <165978.rc836398618@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.rc836398618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836458788
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -41,6 +46,7 @@ with lib.maintainers; {
>        ylecornec
>      ];
>      scope = "Bazel build tool & related tools https://bazel.build/";
> +    featureFreezeTeamName = "Bazel";

Hm, but setting the bool requires setting a team name as well. I don't really see a point in having both since you will always have to set the string and also another bool that is always `true` when the name is set.
