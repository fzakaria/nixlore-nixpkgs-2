From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS: Add OCaml maintainers
Date: Wed, 15 Mar 2023 14:48:10 +0000
Message-ID: <221307.c1470144179@nixpkgs.nixlore.dev>
In-Reply-To: <221307@nixpkgs.nixlore.dev>
References: <221307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221307#issuecomment-1470144179
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone please elaborate (or link to relevant documentation) what’s the meaning of the “team”? Thanks.

https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/reviewing-contributions.chapter.md#maintainer-teams-reviewing-contributions-maintainer-teams

> create a new maintainer team in `maintainers/team-list.nix` when a group is collectively responsible for a collection of packages.

Indexes active maintainers of a domain.
Allows to quickly reference a collective, for:
  * notifying changes (as in CODEOWNERS)
  * requesting reviews
  * referencing maintainers:
     >  meta.maintainers = with maintainers; [ ] ++ teams.ocaml.members;
  * on `@mentions` (like: `@nixos/ocaml` for the entire team) in any comment, issue, or pull request.

References:
* NixOS teams list: https://github.com/orgs/NixOS/teams
* NixOS OCaml team: https://github.com/orgs/NixOS/teams/ocaml/
* GitHub team feature: https://docs.github.com/en/organizations/organizing-members-into-teams/about-teams
* Initial proposal: https://github.com/NixOS/nixpkgs/pull/72125
