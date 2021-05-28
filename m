From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 28 May 2021 18:48:25 +0000
Message-ID: <118661.c850602939@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-850602939
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can now add `backport release-21.05` label to PRs and once they are merged, the bot will make a backport PR!

Note that it doesn't yet work for [rebase/squashed merges](https://github.com/zeebe-io/backport-action/issues/46), so be careful when merging :)
