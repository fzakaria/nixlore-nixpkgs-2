From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: switch the default sandbox shell from busybox to dash
Date: Tue, 06 Jul 2021 11:25:34 +0000
Message-ID: <129428.c874679729@nixpkgs.nixlore.dev>
In-Reply-To: <129428@nixpkgs.nixlore.dev>
References: <129428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129428#issuecomment-874679729
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I'm mainly looking for feedback.   I just checked `nixosTests.installer.simple` (and that it'd fail with a bad sandbox shell).

This shell is an impurity injected into all builds (by default), so I'd be careful with merging the change &ndash; and it doesn't seem suitable for 21.05, contrary to switching busybox to 64-bit `test` command in PR #129412.

_Requested review from people involved in this years ago._
