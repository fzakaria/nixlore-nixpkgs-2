From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 14:20:36 +0000
Message-ID: <165978.rc836486210@nixpkgs.nixlore.dev>
In-Reply-To: <165978.rc836398618@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev> <165978.rc836398618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#discussion_r836486210
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -41,6 +46,7 @@ with lib.maintainers; {
>        ylecornec
>      ];
>      scope = "Bazel build tool & related tools https://bazel.build/";
> +    featureFreezeTeamName = "Bazel";

I would've just made the human-readable name mandatory. Setting it is a small ask for everyone touching this file.
