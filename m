From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create an environment with clang, libc++ with support of clangd
Date: Mon, 13 Jul 2020 12:56:26 +0000
Message-ID: <92739.c657544085@nixpkgs.nixlore.dev>
In-Reply-To: <92739@nixpkgs.nixlore.dev>
References: <92739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92739#issuecomment-657544085
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clangd` doesn't get wrapped like `clang` itself, see also the above issue. Maybe have a look at the wrapper script (`cat $(type -p clang` in the nix-shell) and see if setting some of those environment variables helps.
