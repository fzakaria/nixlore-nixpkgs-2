From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix cflags for finding C++ headers
Date: Wed, 29 Jul 2020 09:17:46 +0000
Message-ID: <94160.c665545236@nixpkgs.nixlore.dev>
In-Reply-To: <94160@nixpkgs.nixlore.dev>
References: <94160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94160#issuecomment-665545236
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, but I think the situation is different here. Swift is largely built by gcc I believe. But while building Swift, its build system also compiles modified versions of LLVM and clang, which it later also runs during the build. For this local clang, these hacks are needed.
