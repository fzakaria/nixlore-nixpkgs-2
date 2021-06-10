From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Thu, 10 Jun 2021 05:52:00 +0000
Message-ID: <121259.c858326325@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-858326325
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> they are a massive pain as well: constant merge conflicts, and no one dares reviewing/accepting PRs regenerating nodpackages for example.
> So it's a tradeoff, with no perfect solution.

But these wouldn’t be issues with per-derivation Cargo lock files.
