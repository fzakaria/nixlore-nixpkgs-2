From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: fixed tests
Date: Sun, 09 Jan 2022 00:28:41 +0000
Message-ID: <152291.c1008196269@nixpkgs.nixlore.dev>
In-Reply-To: <152291@nixpkgs.nixlore.dev>
References: <152291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152291#issuecomment-1008196269
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests seem to hang on test_torch_layer on ofborg and in my local tests. It seems like all tests are passing within 3m on the upstream github actions CI.

What system do you use? I tried building via `nixpkgs-review` tens of times with the proposed fixes on NixOS 21.11 x86_64 (don't have a darwin system unfortunately), and the whole test suite ran for less than 1m. I'm quite at loss here: tried my best to isolate tests, but don't have a lot of experience with PyTorch to determine what could possibly go wrong here. On the other hand, I'd rather not disable this test.
