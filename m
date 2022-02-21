From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add mips64 support
Date: Mon, 21 Feb 2022 09:03:23 +0000
Message-ID: <161165.c1046625078@nixpkgs.nixlore.dev>
In-Reply-To: <161165@nixpkgs.nixlore.dev>
References: <161165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161165#issuecomment-1046625078
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.

It isn't terribly useful without the rest of the support for mips64.  However unlike all the other patches in the series this one can be merged ahead of the one that creates stuff like `stdenv.isMips64` without breaking evaluation.
