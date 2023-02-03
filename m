From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: provide fuse support (xrootdfs) for Darwin and fix the tests
Date: Fri, 03 Feb 2023 19:45:30 +0000
Message-ID: <206969.c1416326513@nixpkgs.nixlore.dev>
In-Reply-To: <206969@nixpkgs.nixlore.dev>
References: <206969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206969#issuecomment-1416326513
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank Just curious, how does revert and redo solves the problem? The code seems the same.

I think `hostPlatform` should be replaced by `stdenv.hostPlatform`.

My PR was just a minimal one, with zero rebuilds on Linux. Feel free to add the tests again.
