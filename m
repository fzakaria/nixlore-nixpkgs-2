From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow use ld-nix.so.conf
Date: Mon, 07 Oct 2024 20:59:01 +0000
Message-ID: <209753.c2397883956@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753#issuecomment-2397883956
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of a reasonable way of implementing plugins against immutable packages with uncontrolled locations. No insights in https://github.com/NixOS/nixpkgs/issues/295035 either. As there is no interest from others it sounds like you have to pave the path of designing something that works (which is not a great answer).
