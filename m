From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Wed, 11 Jan 2023 21:51:49 +0000
Message-ID: <210112.c1379532394@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379532394
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a ~`libtcl`~`pthread_cancel()` problem.  ~I'm going to see if we can put a hack into `libtcl` in order to remove a hack from basically everything else.~
