From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `llvmPackages_git`: bump to LLVM 15
Date: Fri, 24 Mar 2023 13:12:54 +0000
Message-ID: <222894.c1482777064@nixpkgs.nixlore.dev>
In-Reply-To: <222894@nixpkgs.nixlore.dev>
References: <222894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222894#issuecomment-1482777064
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the `at_quick_exit` issues for `libcxx` described [here](https://github.com/NixOS/nixpkgs/pull/194634/commits/ca59a201ca1dfe77bdd5b6ce98b7ac75142549d2). That commit was applied to `_git` in #220527; I need to retarget this PR to `staging`.
