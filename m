From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `include-what-you-use` fails to find standard headers
Date: Thu, 19 Oct 2023 15:32:52 +0000
Message-ID: <189753.c1771230067@nixpkgs.nixlore.dev>
In-Reply-To: <189753@nixpkgs.nixlore.dev>
References: <189753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189753#issuecomment-1771230067
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`include-what-you-use` is an executable that implements a driver to later point at missing includes. I don't think `cc-wrapper` applies headers is. What is worse: `IWYU` has to somehow know the effect of the current `cc-wrapper` (whatever it means for `NIX_CFLAGS_COMPILE` or builtin paths wrapper already implies via `nix-support/cc-flags` and friends).
