From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_restool:_20.12_=E2=86=92_2.4?=
Date: Fri, 22 Jul 2022 23:56:18 +0000
Message-ID: <182203.c1193011367@nixpkgs.nixlore.dev>
In-Reply-To: <182203@nixpkgs.nixlore.dev>
References: <182203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182203#issuecomment-1193011367
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yeah I was a bit unsure about that. Upstream seems to have made a bit of a mess here. It doesn't help that they don't publish release notes, or releases. They seem to have stopped updated the `master` branch, the most recent tag on there follows the (old?) `LSDK-YY.MM` convention. Instead they seem to be developing on the `integration` branch, it's the most recently modified branch.

The arbitrary commit that Fedora has packaged is actually the tip of that branch, one commit after this one:
```
commit 7be71e7d0d0bce3c317c82308247ac901b8aa436
Author: Ioana Ciornei <ioana.ciornei@nxp.com>
Date:   Tue Oct 26 14:46:58 2021 +0300

    restool: increment version to v2.4

    Increment the restool version.
```
so it seems pretty reasonable to take that as a 2.4 "release". It seems to be as close to an actual release as NXP is going to bother with.
