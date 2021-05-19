From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2 blkdeactivate shell script has incorrect hardcoded paths
Date: Wed, 19 May 2021 23:22:37 +0000
Message-ID: <123639.c844562242@nixpkgs.nixlore.dev>
In-Reply-To: <123639@nixpkgs.nixlore.dev>
References: <123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123639#issuecomment-844562242
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could maybe split this script into a separate package or output.

> I didn't find `vdo`

It's not packages yet, AFAIK.

> I consider it a distinct bug that the script fails to take its failure into account

:+1: although I'd say that's an upstream issue.

> but it appears nothing (except me, planning to make a disk management tool) tried to use it

There is a systemd service (`lib/systemd/system/blk-availability.service`) which invokes it, but that's probably not used by anyone.
