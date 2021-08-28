From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_lib.concatStrings_(lib.intersperse_..?= =?utf-8?q?.)_->_lib.concatStringsSep_=E2=80=A6?=
Date: Sat, 28 Aug 2021 18:21:50 +0000
Message-ID: <136043.c907668438@nixpkgs.nixlore.dev>
In-Reply-To: <136043@nixpkgs.nixlore.dev>
References: <136043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136043#issuecomment-907668438
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of these could be further refactored to concatMapStringsSep, but not necessary of course.
> 

I was going to do another treewide PR for that, but I wasn't sure as there is then a tradeoff for performance(specifically env allocations). I think it is better for the individual maintainer to balance maintainability vs performance. What do you think?
