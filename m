From: "jpgu-epam" <jpgu-epam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing/adding python27 derivations
Date: Wed, 12 Aug 2020 10:21:34 +0000
Message-ID: <93978.c672787732@nixpkgs.nixlore.dev>
In-Reply-To: <93978@nixpkgs.nixlore.dev>
References: <93978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93978#issuecomment-672787732
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also:
>
> When backporting changes, please follow https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes.
>
> Namely, you should be doing `git cherry-pick -x <rev>` from a commit that has already landed in master. If the branches have diverged, you may alter the commit or add another commit to ensure that the package is able to still evaluate and build

I'm completely ignorant about this step. Could you give me more specific instructions pretty please?

1. I checked out `release-20.03`
2. Created backport branch
3. Imported my changes.

From here I don't know what should I do. Any help is much appreciated, thanks so much!
