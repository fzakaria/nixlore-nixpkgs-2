From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Fri, 30 Jul 2021 15:45:50 +0000
Message-ID: <120858.c889980345@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-889980345
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate on how this "opt-in" works?

Run the interpreter as `python3 -O` for `opt-1` and `python3 -OO` for `opt-2`. Note things can break. 

> @SuperSandro2000 Thanks! But I'm still confused about the relation between --enable-optimizations for Python itself and optimized bytecode; AFAIK you can use the latter w/o the former.

`--enable-optimizations` is orthogonal to the bytecode optimizations.
