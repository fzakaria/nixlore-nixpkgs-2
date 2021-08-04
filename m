From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: move makeWrapper to nativeBuildInputs
Date: Wed, 04 Aug 2021 18:01:00 +0000
Message-ID: <132685.c892859428@nixpkgs.nixlore.dev>
In-Reply-To: <132685@nixpkgs.nixlore.dev>
References: <132685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132685#issuecomment-892859428
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have we quantified how much time is actually spent in tests in comparison? ~If they take 2 minutes on average, they're no heavier than a GHC compiler-only build.~ <- that was assuming <=100 tests.
