From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove global with lib; statements in pkgs
Date: Sat, 28 Jan 2023 16:01:42 +0000
Message-ID: <211241.c1407428316@nixpkgs.nixlore.dev>
In-Reply-To: <211241@nixpkgs.nixlore.dev>
References: <211241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211241#issuecomment-1407428316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per package would be better - it will be easier to find in the Git history tree.

But it can be harder if you don't use some form of scripted automation.

Usually I do a coarse batch modification as a first pass, then I refine until it doesn't explode my computer :), list all modified files using `git status`, and use the output to feed a quick script written directly in Emacs shell emulator.

My suggestion would be something like

1. open multiple PRs for each directory or bunch of , say, 200 files;
2. each PR should have commits individuated per physical file, or in the case of Nixpkgs, individual expressions.
