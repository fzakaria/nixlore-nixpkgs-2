From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapcache: 1.12.1 -> 1.14.0
Date: Mon, 06 Feb 2023 22:50:29 +0000
Message-ID: <215012.c1419893310@nixpkgs.nixlore.dev>
In-Reply-To: <215012@nixpkgs.nixlore.dev>
References: <215012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215012#issuecomment-1419893310
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215012` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mapcache

Add `NIX_CFLAGS_COMPILE = "-std=c99";` to fix it.
