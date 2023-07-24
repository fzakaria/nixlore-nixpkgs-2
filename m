From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxHash: 0.8.1 -> 0.8.2
Date: Mon, 24 Jul 2023 16:51:24 +0000
Message-ID: <244791.c1648265088@nixpkgs.nixlore.dev>
In-Reply-To: <244791@nixpkgs.nixlore.dev>
References: <244791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244791#issuecomment-1648265088
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  the darwin test fails :/

You mean the ofborg test? That one is an `llvm` build timeout failure:

> error: building of '/nix/store/496nx49a86dqj7nbr52pj83s54187qkc-llvm-11.1.0.drv!dev' from .drv file timed out after 3600 seconds

In my experience it fails most of the time when any `llvm` dependency is touched.
