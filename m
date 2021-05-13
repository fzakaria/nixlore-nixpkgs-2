From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Thu, 13 May 2021 13:55:15 +0000
Message-ID: <122687.c840577857@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-840577857
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you reproduce this locally? I am on macos 10.15 as well and the tests pass locally. I thought this fails on hydra only.

Based on my understanding of the issue (unaligned memory access in vector instructions), I believe whether or not it fails locally is going to depend on the CPU model you have. It doesn't fail on my particular 2016 Macbook, but it seems like @risicle is lucky/unlucky enough to have the right hardware to get it to fail.
