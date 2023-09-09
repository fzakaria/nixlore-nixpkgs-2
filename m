From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: fix build issues with cargo-auditable #253911
Date: Sat, 09 Sep 2023 11:49:32 +0000
Message-ID: <254087.c1712492800@nixpkgs.nixlore.dev>
In-Reply-To: <254087@nixpkgs.nixlore.dev>
References: <254087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254087#issuecomment-1712492800
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I manually added the `fix-cargo-auditable.patch` to my flake based home-manager setup. Would this be sort of count as a "confirmation of the fix"?

Should count, you might also want to run `nix-shell -p nix-info --run "nix-info -m"` and update your comment with the result, especially if you are not on Linux.
