From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taffybar: override src until next Hackage update
Date: Sun, 23 May 2021 23:43:31 +0000
Message-ID: <124099.c846644608@nixpkgs.nixlore.dev>
In-Reply-To: <124099@nixpkgs.nixlore.dev>
References: <124099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124099#issuecomment-846644608
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wasn't sure whether to add an override like this or to bump the pinned hackage version and regenerate.
But I think the latter could cause new build errors, and then we would never get the haskell-updates PR merged.
