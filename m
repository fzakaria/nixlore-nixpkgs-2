From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc_wrapper: Add `pic` to unsupported hardening flags if on i686 LLVM toolchain
Date: Sat, 15 Oct 2022 15:33:19 +0000
Message-ID: <196013.c1279767988@nixpkgs.nixlore.dev>
In-Reply-To: <196013@nixpkgs.nixlore.dev>
References: <196013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196013#issuecomment-1279767988
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resuming comment by @lovesegfault on #195976:
> Please leave a comment explaining why i686 + LLVM requires disabling PIC

This was added during my tests on cross-compiling derivations for `i686`. Some packages (unfortunately, I don't remember which) failed building if `-pic` was specified.
