From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Tue, 16 Mar 2021 06:56:58 +0000
Message-ID: <115167.c800005795@nixpkgs.nixlore.dev>
In-Reply-To: <115167@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#issuecomment-800005795
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with a different approach where `as` is a simple wrapper around an unwrapped `clang` in `darwin.binutils`. Now it affects `x86_64-darwin` as well, which I haven't tested yet.

GCC compiles without excessive warnings on `aarch64-darwin` for me, so at least that works as expected.

This should probably target staging now that we're messing with `stdenv`. Somebody needs to ask the bot (I can't).

Let me know what you think.
