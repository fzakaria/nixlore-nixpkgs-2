From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.8.3 -> 0.9.3
Date: Wed, 29 Sep 2021 15:44:30 +0000
Message-ID: <139915.c930300003@nixpkgs.nixlore.dev>
In-Reply-To: <139915@nixpkgs.nixlore.dev>
References: <139915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139915#issuecomment-930300003
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a recurring annoyance with `buildGoModule`, subPaths avoids the issue but also avoids the vast majority of tests.
It might be good if we had a buildSubPaths option or something.

`?       github.com/google/ko    [no test files]`

I'll do the same as I did in scorecard
