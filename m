From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_21: init at 1.21rc3
Date: Fri, 28 Jul 2023 20:44:41 +0000
Message-ID: <238100.c1656317057@nixpkgs.nixlore.dev>
In-Reply-To: <238100@nixpkgs.nixlore.dev>
References: <238100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238100#issuecomment-1656317057
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a version of this I'm maintaining as well. A few diffs, I didn't have to set as many env vars as you did.

I also rewrote `print-hashes` to not have duplicates and also added a 121 bootstrap.

This means I have Go cross-compiling working for my riscv64 targets, which is nice, since they have published bootstrap binary builds for riscv64.

Please feel free to steal commits: https://github.com/colemickens/nixpkgs/commits/go121
