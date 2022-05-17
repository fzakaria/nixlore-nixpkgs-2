From: "JCoMcL" <JCoMcL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cgal: init at unstable-20220516
Date: Tue, 17 May 2022 12:19:03 +0000
Message-ID: <173278.c1128798571@nixpkgs.nixlore.dev>
In-Reply-To: <173278@nixpkgs.nixlore.dev>
References: <173278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278#issuecomment-1128798571
X-GitHub-Login: JCoMcL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How exactly did you test these?

 I did `nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder>` as described in [the manual](https://nixos.org/manual/nixpkgs/stable/#chap-submitting-changes), verified that `python.withPackages` worked with my package, verified that I could import it (`python -c 'import CGAL'`) and that I could use it without it crashing. If it's automated testing you want, I haven't done anything of the sort.

 > Please add yourself to maintainers/maintainer-list.nix in a separate commit.

 Mind telling me what I'm signing myself up for by making myself the maintainer of this package? If it's NixOS policy to not accept packages before someone's promised to make sure it stays up-to-date then perhaps this package isn't a good fit. I'm only submitting it because I had it and thought I might-as-well share. I don't mean to make a fuss, I just want to by sure I'm not making any promises I can't keep.
