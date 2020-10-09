From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: build with zstd support
Date: Fri, 09 Oct 2020 18:17:55 +0000
Message-ID: <100096.c706332642@nixpkgs.nixlore.dev>
In-Reply-To: <100096@nixpkgs.nixlore.dev>
References: <100096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100096#issuecomment-706332642
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now that I'm looking a bit closer, do we even _need_ to include `zstd` explicitly?
Re: https://github.com/KDE/heaptrack/blob/21c21b825dd8c41b4740cd1988780a38554b8dad/CMakeLists.txt#L30

Perhaps I'm reading it wrong, and Zstd _depends_ on Boost iostream support?
In which case, false alarm, we should be fine 😬
