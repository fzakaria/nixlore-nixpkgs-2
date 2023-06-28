From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Wed, 28 Jun 2023 09:57:45 +0000
Message-ID: <186484.c1611118424@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#issuecomment-1611118424
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> patching their master branch and waiting for the next release can take a while.

There's a major LLVM release [every six months](https://www.llvm.org/docs/HowToReleaseLLVM.html).  That's not a long time in the context of adding a whole new platform.  And it would be fine to backport patches to get support available early — backports are very different to patches we might never get rid of.

> Maybe the platform only wants to support building with GCC and not LLVM.

In that case, it would be fine not to support LLVM for that platform.
