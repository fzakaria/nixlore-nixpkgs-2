From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Tue, 19 Apr 2022 06:04:36 +0000
Message-ID: <165732.c1102127053@nixpkgs.nixlore.dev>
In-Reply-To: <165732@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#issuecomment-1102127053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite many breakages do reach master all the time, even for packages built on Hydra, if we look at absolute numbers.  It's one of the reasons why stable releases exist, also in many other distros.  If you care about packages that don't get build on Hydra.nixos.org and/or OfBorg CI, I can't see how to significantly improve this for them without attacking the fact that they don't get build.  Without that noone will even know that there is a breakage.  (we're getting very off-topic on this thread)

EDIT: but maybe you or someone else will have another suggestion.  Feel free to start a thread somewhere and mention me or cross-link from here.

In particular, this gcc bump had larger negative impact than I hoped, but that doesn't seem very related to the "system" questions.
