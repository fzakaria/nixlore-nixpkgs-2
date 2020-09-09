From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: fix build on darwin
Date: Wed, 09 Sep 2020 10:42:20 +0000
Message-ID: <97525.c689479721@nixpkgs.nixlore.dev>
In-Reply-To: <97525@nixpkgs.nixlore.dev>
References: <97525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97525#issuecomment-689479721
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the condition from `stdenv.isDarwin` to `stdenv.cc.isClang` because this does not depend on the platform but on the compiler (clang).
