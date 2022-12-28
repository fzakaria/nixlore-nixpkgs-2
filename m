From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizip2 -> minizip-ng: 2.10.6 -> 3.0.7
Date: Wed, 28 Dec 2022 23:31:29 +0000
Message-ID: <205689.c1366980611@nixpkgs.nixlore.dev>
In-Reply-To: <205689@nixpkgs.nixlore.dev>
References: <205689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205689#issuecomment-1366980611
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improve compat symlinks as suggested. Fix a broken symlink in the `pkgsStatic`-case (`-ng.so` -> `.so` while `.so` does not exist, because there is only `.a`).

Adding backport to 22.11 to ease backporting of security fixes in #208013.
