From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Print `_allFlags` debug output to stderr
Date: Thu, 10 Aug 2023 12:35:58 +0000
Message-ID: <248340.c1673136506@nixpkgs.nixlore.dev>
In-Reply-To: <248340@nixpkgs.nixlore.dev>
References: <248340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248340#issuecomment-1673136506
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be tested with
`nix build --impure --expr 'with import ./. {}; stdenv.cc.bintools.overrideAttrs { NIX_DEBUG = 6; }'`
and checking `nix-support/setup-hook`

No debug lines now
