From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Sat, 12 Nov 2022 15:41:56 +0000
Message-ID: <200082.c1312510157@nixpkgs.nixlore.dev>
In-Reply-To: <200082@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#issuecomment-1312510157
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To hopefully get out of the deadlock, I relaxed the requirement and still accept a multi-line string. A warning is emitted in this case. The changelog message still has the stronger wording "requires a list of strings". So those who read the changelog will think they must update and those who don't read it will see a warning. But the fetcher continues to work for either.

I guess that after the 22.11 release is out, we'd switch the fetcher to hard fail in case of (multi-line) string and merge it to master. (?)

Please review again.
