From: "stolyaroleh" <stolyaroleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: don't use optimizations on Darwin
Date: Fri, 03 Jul 2020 00:28:32 +0000
Message-ID: <90174.c653271662@nixpkgs.nixlore.dev>
In-Reply-To: <90174@nixpkgs.nixlore.dev>
References: <90174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90174#issuecomment-653271662
X-GitHub-Login: stolyaroleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a better idea would be to look at `stdenv.cc.isClang` instead? Otherwise, it will still attempt to build Python with optimizations when building with `clang` on Linux instead of `gcc`.
