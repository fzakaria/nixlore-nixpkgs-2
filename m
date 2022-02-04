From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclc: fix libclc.pc file
Date: Fri, 04 Feb 2022 02:13:39 +0000
Message-ID: <153954.c1029575954@nixpkgs.nixlore.dev>
In-Reply-To: <153954@nixpkgs.nixlore.dev>
References: <153954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153954#issuecomment-1029575954
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an upstream revision for this, which may be a cleaner fix: https://reviews.llvm.org/D118959

This looks like a reasonable workaround to me. Please target the staging branch due to the high rebuild count.
