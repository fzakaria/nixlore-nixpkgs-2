From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Downgrade llvmPackages_latest to 12 on Darwin
Date: Sun, 21 Nov 2021 14:26:19 +0000
Message-ID: <146517.c974827019@nixpkgs.nixlore.dev>
In-Reply-To: <146517@nixpkgs.nixlore.dev>
References: <146517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146517#issuecomment-974827019
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've enabled `llvmPackages_12.llvm-manpages` in a572e7e249be8cdf144caa144f3861a4b48d4f50, since the lack of it seemed to be causing the ofborg failures.
