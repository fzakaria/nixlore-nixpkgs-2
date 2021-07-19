From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbd: update search-paths.patch
Date: Mon, 19 Jul 2021 16:34:21 +0000
Message-ID: <125704.c882691125@nixpkgs.nixlore.dev>
In-Reply-To: <125704@nixpkgs.nixlore.dev>
References: <125704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125704#issuecomment-882691125
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj: sure, but does that mean I have to create a new pull request? I'm not an expert of this pull-request-thingy :^)

No, there's never need to open another pull request. Do any change you wish to you local branch and the force push to the remote branch.

If you're not familiar with git in general, to fixup a commit I usually do this:

1. change the file that needs to be fixed
2. `git add <file>`
3. `git commit -m fix"`
3. `git rebase -i HEAD~2`
  [a text editor should open]
4. replace the word `pick` with `fixup` in the last line, save and quit

This "squashes" the last two commits together keeping the original commit message.

Btw, there's a (trivial) merge conflict in all-tests.nix, so you'd also need to rebase you branch against master
