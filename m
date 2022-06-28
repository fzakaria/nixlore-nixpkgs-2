From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Tue, 28 Jun 2022 21:57:55 +0000
Message-ID: <168213.c1169322084@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1169322084
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How embarrassing: my last force-push was from the wrong branch on my end.  I have fixed this.

Is there any way to resolve merge conflicts on github without doing a force-push, and without having to use their text-editor-in-the-web-browser?  Force-pushes are so error-prone...

With `git format-patch`/`git am`, thing being uploaded is a range of commit-hashes rather than just the tip.  I guess github must not have this, because if it did we wouldn't need to set the "base branch" manually via the web UI.

I've started draftifying before each force-push to prevent mistakes from causing mass-pings.

> Still waiting on #169378, right?

~~It looks like that is no longer a prerequisite for this PR, when cherry-picked onto `master` -- probably due to version bumps in binutils or glibc since it was opened.

I am re-verifying at `staging`.~~

Sadly, #169378 is still required in order for `stdenv` to build on `powerpc64le-linux`.
