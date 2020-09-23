From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] python3Packages.parse: 1.16.0 -> 1.18.0, python-docx: run behave tests
Date: Wed, 23 Sep 2020 16:28:50 +0000
Message-ID: <98569.c697646097@nixpkgs.nixlore.dev>
In-Reply-To: <98569@nixpkgs.nixlore.dev>
References: <98569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98569#issuecomment-697646097
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When backporting changes, please follow https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes.

Namely, you should be doing `git cherry-pick -x <rev>` from a commit that has already landed in master. If the branches have diverged, you may alter the commit or add another commit to ensure that the package is able to still evaluate and build

the hashes are:
- 0f34c4eb33d407ce6cd2e7b1b31938a04b3db9d5
- f690cacb06c8980b16cd10d1ffd93dcc3d409464
- 6543cbf571af6be8eeface44a8b0e78c13d2037a

Since i did a rebase and merge, they were given new hashes on master
