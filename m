From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: fix crossSystem localSystem comparison
Date: Sat, 17 Jun 2023 21:03:09 +0000
Message-ID: <237427.c1595860459@nixpkgs.nixlore.dev>
In-Reply-To: <237427@nixpkgs.nixlore.dev>
References: <237427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237427#issuecomment-1595860459
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the real solution is to either
> a. make equality break, so that nobody can use it by accident, or
> b. remove all functions and put them in `lib.systems` instead.

I think these are the only two reasonable solutions.

Does anybody object strongly to (b)?

Edit: https://github.com/NixOS/nixpkgs/pull/238331
