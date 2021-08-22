From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Sun, 22 Aug 2021 16:38:55 +0000
Message-ID: <89787.c903295944@nixpkgs.nixlore.dev>
In-Reply-To: <89787@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#issuecomment-903295944
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that I've handled all review comments, save for the following:
* Closure size: Yes, let's go smaller. I don't know what folks would prefer to do, but I would be okay with putting e.g. `relpipe.in-csv` in there. Do we just make an attrset and merge it into the symlink farm? This seems like a nice feature that doesn't have to block this PR.
* Python version: `relpipe-tr-python` is hardcoded upstream to build against Python 3.6 alone. This can probably be patched later in another PR, if we need more flexibility. I already tried the simple obvious tricks for making the build instructions more flexible, but they did not work.
* Rebase: This branch is relatively old for not having any merge conflicts! I don't think I need to rebase yet though.

Thanks for coming with me on this marathon. I'm renaming the PR to indicate that the merge would make 0.17.1 available, not 0.16.
