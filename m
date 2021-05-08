From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlrose: fix build
Date: Sat, 08 May 2021 19:25:33 +0000
Message-ID: <122207.c835481804@nixpkgs.nixlore.dev>
In-Reply-To: <122207@nixpkgs.nixlore.dev>
References: <122207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122207#issuecomment-835481804
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It seems like the test that failed on aarch64 + python39 might be flakey, because the python39 build does not fail on my x86_64-inux desktop. I'm going to poke a little bit at it, but if I don't see anything obvious I will just disable that test.~ I fixed the random seed, which is relevant for this tests (and lots of others in this package). Hopefully that helps.
