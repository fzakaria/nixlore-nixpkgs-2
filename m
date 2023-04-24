From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference on `xgcc-*-libgcc` package
Date: Mon, 24 Apr 2023 20:53:29 +0000
Message-ID: <227981.c1520810655@nixpkgs.nixlore.dev>
In-Reply-To: <227981@nixpkgs.nixlore.dev>
References: <227981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227981#issuecomment-1520810655
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since #209870, every package which depends on `glibc` has a dependency on `xgcc-*-libgcc`:

Correct.  That is not a bug.

Glibc has required libgcc for over a decade by now; we simply weren't packaging it separately.
