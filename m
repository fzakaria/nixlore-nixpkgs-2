From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Thu, 21 Sep 2023 18:43:44 +0000
Message-ID: <255192.c1730115407@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1730115407
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Response files would not help shorter term either: https://trofi.github.io/posts/299-maximum-argument-count-on-linux-and-in-gcc.html

It might be simpler to patch `gcc` and `clang` directly until response file infrastructure is ready.
