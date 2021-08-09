From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-21.05-darwin upgrade python 3.9.4 -> 3.9.6
Date: Mon, 09 Aug 2021 00:11:33 +0000
Message-ID: <133199.r724951323@nixpkgs.nixlore.dev>
In-Reply-To: <133199@nixpkgs.nixlore.dev>
References: <133199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133199#pullrequestreview-724951323
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your interest.

This is not how upgrades to the stable branch are working. Multiple issues:

- Please don't delete the PR template and give a motivation
- Updates/Backports need to be cherry-picked from master
- The reason for the backport needs to be explained
- Backports to the stable branch would need to go into `release-21.05`

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes.

I don't think there is currently a precedent for upgrading cpython in a stable release cycle. But it is worth a discussion if we should. And if we do we should upgrade all python versions, not just python39.

CC @jonringer @FRidh
