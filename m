From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodePackages: cleanup overrides and add meta.mainProgram to many packages
Date: Mon, 16 May 2022 20:32:39 +0000
Message-ID: <171863.c1128108208@nixpkgs.nixlore.dev>
In-Reply-To: <171863@nixpkgs.nixlore.dev>
References: <171863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171863#issuecomment-1128108208
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> It's not really nice that this'll create merge conflicts, but so be it.

FWIW, it will only cause merge conflicts for folks that had an open PR editing `default.nix` before this was merged, and resolving those should be as easy as moving the changes over to `overrides.nix` and renaming `self` and `super` to `final` and `prev` respectively. It was just a little bit more of a hassle on my end since I had to manually hunt for what was changed in `default.nix` when rebasing, and ensure I properly propagated those changes through the commits in this PR.
