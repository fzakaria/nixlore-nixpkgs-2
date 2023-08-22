From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.13 -> 1.3
Date: Tue, 22 Aug 2023 07:42:29 +0000
Message-ID: <250131.c1687645112@nixpkgs.nixlore.dev>
In-Reply-To: <250131@nixpkgs.nixlore.dev>
References: <250131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250131#issuecomment-1687645112
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both fixes reached `staging`. Rebased the branch against `staging`.

I tried to build a few thousands of packages with direct `zlib` dependency and saw no failures so far.

We could do one of two things:
1. just merge it to `staging` (ready)
2. have a hydra jobset (should wait for fixes to reach `master` and then rebase again)
