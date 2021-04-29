From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] last-resort: init at 13.001
Date: Thu, 29 Apr 2021 16:28:23 +0000
Message-ID: <120729.rc623210228@nixpkgs.nixlore.dev>
In-Reply-To: <120729.rc621116027@nixpkgs.nixlore.dev>
References: <120729@nixpkgs.nixlore.dev> <120729.rc621116027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120729#discussion_r623210228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10299,6 +10299,12 @@
>      githubId = 2212422;
>      name = "uwap";
>    };
> +  V = {

> I am kind of dismayed by people seriously telling other people that they “can’t have a name”.

I don't think that was the case at all, sandro suggested the github handle. Everyone agrees there's no technical reason to disallow a name like "V", just a subjective preference. Personally, I find it "easier" to mention someone to do `@<maintainer>` than `@$(nix eval .#lib.maintainers.<maintainer>.github)`, which is why personally I would prefer the github handle (Also, with a single letter, I'll probably have some additional cognitive dissonance about whether it's correct and have to verify). However, there's always the possibility of nixpkgs moving away from github, and trying to keep alignment with github would be irrelevant anyway.

Anyway, from a largely third party perspective, there's is discontinuity between the suggestion to use the github handle and everything that followed.
