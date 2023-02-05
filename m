From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: 1.0.4 -> 1.2.0
Date: Sun, 05 Feb 2023 14:31:46 +0000
Message-ID: <214751.c1417973492@nixpkgs.nixlore.dev>
In-Reply-To: <214751@nixpkgs.nixlore.dev>
References: <214751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214751#issuecomment-1417973492
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whisper-cpp> /nix/store/v1nxrwb4ls09sbbrwlkgxs7dlw8paksh-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include/f16cintrin.h:52:1: error: inlining failed in call to 'always_inline' '_mm256_cvtph_ps': target specific option mismatch

Fails to build on machines older than Intel 3rd gen. Coincidentally one of my builders is a 2nd gen machine. But I think there is nothing we can do about that.
