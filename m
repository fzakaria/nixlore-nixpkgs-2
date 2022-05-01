From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc11 for riscv
Date: Sun, 01 May 2022 04:18:54 +0000
Message-ID: <170991.c1114127650@nixpkgs.nixlore.dev>
In-Reply-To: <170991@nixpkgs.nixlore.dev>
References: <170991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170991#issuecomment-1114127650
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I think the original gcc 10 -> 11 bump should have just changed it to `else 11` instead of adding yet another special case.
