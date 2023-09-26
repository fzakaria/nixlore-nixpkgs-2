From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 21:28:26 +0000
Message-ID: <254813.c1736327550@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1736327550
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I addressed most of @SuperSandro2000's comments, and bumped the Rosenpass version a bit, to a revision that contains a fix for the stack size in tests. Now, the NixOS test fails on my machine (also with version 0.2.0), which I still have to investigate. Please feel free to re-review in the meantime.
