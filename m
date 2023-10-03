From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: support clang-based stdenv
Date: Tue, 03 Oct 2023 13:14:04 +0000
Message-ID: <257950.c1744955391@nixpkgs.nixlore.dev>
In-Reply-To: <257950@nixpkgs.nixlore.dev>
References: <257950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257950#issuecomment-1744955391
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was wrong because `cc-rs` relies on the name of the compiler to detect whether this is Clang or a GNU GCC.

That's horrifying.  Can it be fixed?
