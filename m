From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 4.3 -> 4.4
Date: Tue, 24 Aug 2021 21:11:41 +0000
Message-ID: <135527.c904980057@nixpkgs.nixlore.dev>
In-Reply-To: <135527@nixpkgs.nixlore.dev>
References: <135527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135527#issuecomment-904980057
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi It should help to do git rebase -i `git merge-base upstream/master upstream/staging` before flipping the switch

My apologies for the reviewer spam /o\. First time(ish) flipping branches.

Just to clarify the procedure for me:
1. Rebase to merge base, force-push (effectively remove all the commits from both branches to make merge a no-op).
2. Flip target branch in the UI.
3. Reset to new branch, apply commits and push.

Does it sound about right?
