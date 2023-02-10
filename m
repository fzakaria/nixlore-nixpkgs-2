From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: provide fuse support (xrootdfs) for Darwin and fix the tests
Date: Fri, 10 Feb 2023 00:02:03 +0000
Message-ID: <206969.c1424996926@nixpkgs.nixlore.dev>
In-Reply-To: <206969@nixpkgs.nixlore.dev>
References: <206969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206969#issuecomment-1424996926
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My PR was just a minimal one, with zero rebuilds on Linux. Feel free to add the tests again.

That's because the position of `fuse` in the `buildInputs` aren't changed.

I try to place them in alphabetical order, which changes its position when moving it up and causes the rebuild.
