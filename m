From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Sun, 02 Apr 2023 20:42:24 +0000
Message-ID: <223861.c1493435677@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1493435677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, started on a mips64 host, which can native-compile mips32:

It's on the final (stage4) build of `binutils` so it should be done in a few hours.

@trofi were you planning on merging this now or after the `staging` branchoff on 2023-May-15?  If you don't mind waiting until the branchoff, I'll approve this when my build finishes.  If there's some motivation for merging it before the branchoff we should probably run a full hydra jobset first... I don't see any reason why this would break things, but changing the `-rpath` flags of every package this close to ZHF makes me a bit nervous.
