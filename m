From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: "no squash merges"
Date: Wed, 07 Dec 2022 00:49:10 +0000
Message-ID: <196153.c1340221336@nixpkgs.nixlore.dev>
In-Reply-To: <196153@nixpkgs.nixlore.dev>
References: <196153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196153#issuecomment-1340221336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't disable squash merge because running ``git push -f`` aka force pushing into pull requests takes usually a really long time, sometimes as much as 10 minutes or more. When you are just fix a space for the editor check or change the commit message to fix the contributing guide then this is a big waste of reviewers time.

Also this change was not communicated anywhere and I just found it by accident in a force push that also contained a rebase on master.
