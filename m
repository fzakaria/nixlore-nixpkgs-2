From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Tue, 23 Jun 2020 19:44:44 +0000
Message-ID: <91347.c648379544@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#issuecomment-648379544
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please see #56348 for the unexpected behavior it causes. It should be using clang/gcc from the PATH by default.
> 
> CC_FOR_TARGET is not set for a non-cross compile build, which means it uses CC to set the default C compiler. This means it sets the default C compiler to the one used during build, which is unexpected. This is what CC_FOR_TARGET is for.

Ah so you are using the clang provided by your system rather than nix?
