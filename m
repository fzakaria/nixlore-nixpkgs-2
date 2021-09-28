From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.procex: Don't mark as broken
Date: Tue, 28 Sep 2021 21:14:12 +0000
Message-ID: <139806.c929630082@nixpkgs.nixlore.dev>
In-Reply-To: <139806@nixpkgs.nixlore.dev>
References: <139806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139806#issuecomment-929630082
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you run maintainers/scripts/haskell/regenerate-haskell-packages.sh? I wonder why the `hydraPlatforms = none` line is not removed.
> 
> Also can you please base this PR on the haskell-updates branch?

Just remember these for next time, I've done the necessary changes myself and cherry-picked your commit as ca33fe38ad110aeeb346a570499a70c1648ce45b on top of `haskell-updates` myself.
