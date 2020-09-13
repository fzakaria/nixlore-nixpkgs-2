From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_hop:_2.5.1_=E2=86=92_3.3.0?=
Date: Sun, 13 Sep 2020 22:25:09 +0000
Message-ID: <97887.c691734001@nixpkgs.nixlore.dev>
In-Reply-To: <97887@nixpkgs.nixlore.dev>
References: <97887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97887#issuecomment-691734001
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, no, I haven't quite got to the bottom of it. I do know you've got to provide `darwin.apple_sdk.frameworks.ApplicationServices` to `bigloo` to get it a step further, however the sticking point is during the final link of the `bigloo` executable it fails to find its own bundled `libunistring` and `pcre` (which it _did_ manage to successfully build). Strange.
