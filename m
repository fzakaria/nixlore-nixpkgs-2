From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] zfs: 2.1.4 -> 2.1.5
Date: Fri, 24 Jun 2022 07:54:06 +0000
Message-ID: <178830.c1165306450@nixpkgs.nixlore.dev>
In-Reply-To: <178830@nixpkgs.nixlore.dev>
References: <178830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178830#issuecomment-1165306450
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wrote this confusingly.

If we backport this, we effectively make it appear in the 22.05 release - so the release notes on master should also reflect that, and not pretend it'll only ever end up in 22.11.

I propose sending a PR to master that moves it to the 22.05 release notes, and then cherry-pick both commits in this PR.
