From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.meta.platforms: restrict to upstream-supported $TARGET_CPUs
Date: Mon, 26 Jun 2023 12:01:31 +0000
Message-ID: <194148.c1607324123@nixpkgs.nixlore.dev>
In-Reply-To: <194148@nixpkgs.nixlore.dev>
References: <194148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194148#issuecomment-1607324123
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I confirmed that zfs does in fact build on armv7.  So we should add it to the allowed platforms.

Or, even better, go back to enumerating the `badPlatforms` (the platforms on which this does *not* build) instead of `platforms` (the platforms on which it does build), like the [original version of this PR did](https://github.com/NixOS/nixpkgs/pull/194148#issuecomment-1266538653).

Or, best of all, let people turn off ZFS.
