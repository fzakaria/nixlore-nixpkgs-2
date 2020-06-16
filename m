From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 16 Jun 2020 20:01:09 +0000
Message-ID: <90447.c644982412@nixpkgs.nixlore.dev>
In-Reply-To: <90447@nixpkgs.nixlore.dev>
References: <90447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90447#issuecomment-644982412
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tracking regressions for pythonRecompileBytecodeHook in #90516. Might have to revert.

If a lot of the pain is around python2, then I say we don't revert. Python2 is being phased out, and I think having deterministic builds for python is an admirable thing.
