From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Wed, 11 May 2022 18:11:20 +0000
Message-ID: <171863.c1124125167@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1124125167
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building some of the packages with diffs and that seems to be ok.

Note that nodePackages is not recursed into by hydra, ofborg or nixpkgs-review, so it's no surprise there are no rebuilds to me. Even if all of nodePackages was rebuilt none of those tools would report rebuilds.

In general the diff for the first 2 commit looks ok (still need to look at the third), although it's quite messy. But not seeing any big surprises.
