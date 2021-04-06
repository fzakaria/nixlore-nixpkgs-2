From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 06 Apr 2021 10:35:08 +0000
Message-ID: <118000.c814015122@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-814015122
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: numerical precision tests need some care to figure out whether they are an upstream problem with over-constraining the exact answer expected. I think it is fine to merge the version that has not improvement over 1.5 in terms of testing (although of course it would be nice to run at least some of the «discrete» tests). On the other hand, if a build with separate LLVM is almost done, maybe it is better to just merge it once it's ready.
