From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak selected packages
Date: Sun, 27 Nov 2022 22:28:50 +0000
Message-ID: <203327.r1195064829@nixpkgs.nixlore.dev>
In-Reply-To: <203327@nixpkgs.nixlore.dev>
References: <203327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203327#pullrequestreview-1195064829
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good!

When I tried compiling these locally, `vinyl-updates` is still correctly marked broken, and `htoml` looks like it has trouble compiling.

I removed the override for `vinyl-updates` in commit b239a47c8d7.  I remarked `htoml` as broken in commit 42d1913978b.  If you had intended to get these working as well, please feel free to revert these commits in a follow-up PR (or just redo the changes).

Thanks again!  These PRs are really great!
