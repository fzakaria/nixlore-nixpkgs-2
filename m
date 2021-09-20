From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxHeaders: 5.12 -> 5.14
Date: Mon, 20 Sep 2021 18:42:13 +0000
Message-ID: <136358.c923182996@nixpkgs.nixlore.dev>
In-Reply-To: <136358@nixpkgs.nixlore.dev>
References: <136358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136358#issuecomment-923182996
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this PR against current `staging`. I hope it's intended result.

I assume something is controversial here (missing one-off world rebuild? i don't know how to trigger it).

Should I move gcc/llvm fixes to a separate PR if it helps them get merged faster? I'm afraid I'm about to send more patches against `llvm` and `gcc` to support gcc-11 and that would conflict in `patches = ` area.
