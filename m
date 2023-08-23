From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ruamel-base: add pythonNamespaces to remove nspkg.pth file
Date: Wed, 23 Aug 2023 07:08:31 +0000
Message-ID: <250830.c1689400881@nixpkgs.nixlore.dev>
In-Reply-To: <250830@nixpkgs.nixlore.dev>
References: <250830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250830#issuecomment-1689400881
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KiruyaMomochi, thanks for submitting this PR!

In the future, when changing the base branch, I recommend first marking the PR as **draft**.  Then change the branch and force-push, then unmark it as draft.

Github's UI for changing the base branch is really terrible, and often causes a mass-review-request from everybody in the codeowners file during the branch change.  But it *won't* do this for a PR which is marked as draft at the time the base-change or force-push happens.
