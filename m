From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: 2.49 -> 2.50pre2023-01-12; 2.50pre20171114 -> remove
Date: Tue, 26 Sep 2023 09:06:11 +0000
Message-ID: <236927.c1735132340@nixpkgs.nixlore.dev>
In-Reply-To: <236927@nixpkgs.nixlore.dev>
References: <236927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236927#issuecomment-1735132340
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like (at least) OpenGL part of CLX does not build on macOS? Although this probably means that the main console part does build.

I finally got temporary access to a darwin machine and was able to fix the build. Please check the latest commit.

> Separately: if you consider this a replacement for the main line, maybe fix the error of my ways six years ago and use `2.49-unstable-2023-01-09` instead of a `2.50pre`-based version? (Using past versions instead of prediceted future ones for snapshots without upstream versions, as has been argued in the last couple of years)

In this case we're building of the `2.50` branch though, so I'd argue that naming is more correct than `2.49-unstable`.
