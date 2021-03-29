From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] backport python3Packages.furl: fix build
Date: Mon, 29 Mar 2021 16:45:53 +0000
Message-ID: <117950.c809535897@nixpkgs.nixlore.dev>
In-Reply-To: <117950@nixpkgs.nixlore.dev>
References: <117950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117950#issuecomment-809535897
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Namely, you should be doing git cherry-pick -x <rev> from a commit that has already landed in master. If the branches have diverged, you may alter the commit or add another commit to ensure that the package is able to still evaluate and build

Ah, I didn't do the `-x`. Thanks.

Fixed both points, I believe :)
