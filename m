From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use wrapQtApp in puddletag
Date: Wed, 11 Nov 2020 16:44:38 +0000
Message-ID: <103093.c725531416@nixpkgs.nixlore.dev>
In-Reply-To: <103093@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093#issuecomment-725531416
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase on master and use a commit message like `puddletag: fix binary execution with wrapQtApp` as hinted in CONTRIBUTING.md.

I'd generally recommend to avoid formatting lines of code that doesn't need to be touched, to avoid conflicts in merges, reverts, cherry-picks etc.

> Is staging-20.09 the correct target branch?

It doesn't cause a rebuild, so a backport of the change in `master` can target `release-20.09` directly.
