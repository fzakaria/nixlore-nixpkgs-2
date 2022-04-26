From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cc-wrapper, clang-tools: move libcxx before cflags
Date: Tue, 26 Apr 2022 16:30:09 +0000
Message-ID: <169962.c1110004765@nixpkgs.nixlore.dev>
In-Reply-To: <169962@nixpkgs.nixlore.dev>
References: <169962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169962#issuecomment-1110004765
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll need some time to set up an x86_64 Linux box to try to reproduce the build failure in libuv.

I set one up and couldn't reproduce the libuv build (which is actually a test) failure. I triggered a couple new builds, and they went away, so it looks flaky. I think this is ready for review, unless the hanging Darwin tests could somehow be triggered to further verify this.
