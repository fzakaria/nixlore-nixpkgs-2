From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] implicitcad: init at 0.3.0.0
Date: Thu, 03 Dec 2020 15:15:36 +0000
Message-ID: <105798.c738070248@nixpkgs.nixlore.dev>
In-Reply-To: <105798@nixpkgs.nixlore.dev>
References: <105798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105798#issuecomment-738070248
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks tho - I don't think this is necessary as it's already distributed as part of Haskell package set.

It's also getting a lot of refactoring / usability improvements recently so next version should fix remaining issues with it (extended haddocks, disabled implicitsnap / benchmarks by default).

See https://github.com/colah/ImplicitCAD/blob/master/CHANGELOG.md

You might want grab repo and use nix-shell / nix-build till the release. I think it won't take long as it's stabilizing pretty nicely atm.

Also the addition of you as a maintainer should be separate commit.
