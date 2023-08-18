From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cling: tidy/simplify + add experimental libc++ support
Date: Fri, 18 Aug 2023 16:54:54 +0000
Message-ID: <247253.c1684186268@nixpkgs.nixlore.dev>
In-Reply-To: <247253@nixpkgs.nixlore.dev>
References: <247253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247253#issuecomment-1684186268
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The compiler used to compile Cling may affect the runtime include and lib directories it expects to be run with. Cling builds against (a fork of) Clang, so we prefer to use Clang as the compiler as well for consistency.

Is there a specific problem that you saw, or this is done "just in case"?
