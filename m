From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Mon, 30 Nov 2020 23:31:11 +0000
Message-ID: <97023.c736117967@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-736117967
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I think this PR is ready. I opted for `_module.checks.<name>.assertion` instead of `.check` or `.condition`, because `.assertion` is clearer that it needs to succeed.

I rebased the commit on top of master, fixing any intermediate issues introduced (due to https://github.com/NixOS/nixpkgs/pull/101139), so the initial 9 commits are pretty much the same as before.

The last 4 commits are new. I also updated the PR description at the top to match the latest state.

@roberth @Profpatsch Would love a (re-)review
