From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrappers inconsistently treats `-idirafter` between native and cross-compilers
Date: Wed, 26 Jul 2023 15:45:51 +0000
Message-ID: <245455.c1652080641@nixpkgs.nixlore.dev>
In-Reply-To: <245455@nixpkgs.nixlore.dev>
References: <245455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245455#issuecomment-1652080641
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to https://github.com/NixOS/nixpkgs/pull/219811 `gcc: do not install sys-include headers for cross-compilers`

Proposed the revert in https://github.com/NixOS/nixpkgs/pull/245550
