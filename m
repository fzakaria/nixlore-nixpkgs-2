From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Tue, 12 Apr 2022 22:21:11 +0000
Message-ID: <161162.c1097286765@nixpkgs.nixlore.dev>
In-Reply-To: <161162@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#issuecomment-1097286765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, latest push should fix the breakage.  The patch to backport mips64n64 support doesn't apply cleanly to anything before 1.65, but very few packages require a version of boost older than that.
