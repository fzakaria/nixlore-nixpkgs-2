From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] gnugrep: 3.7 -> 3.11
Date: Mon, 29 May 2023 16:42:27 +0000
Message-ID: <228714.c1567337706@nixpkgs.nixlore.dev>
In-Reply-To: <228714@nixpkgs.nixlore.dev>
References: <228714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1567337706
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break `pkgsStatic.gnugrep` for me on x86_64 linux, with 4 tests failing: `test-nl_langinfo-mt`, `test-setlocale_null-mt-one`, `test-setlocale_null-mt-all`, `test-thread_create`.
