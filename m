From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: unstable-2020-11-13 -> unstable-2021-10-28
Date: Mon, 01 Nov 2021 22:18:16 +0000
Message-ID: <143749.c956738954@nixpkgs.nixlore.dev>
In-Reply-To: <143749@nixpkgs.nixlore.dev>
References: <143749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143749#issuecomment-956738954
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done.
A few things though:

- Am I right or wrong in removing __GL_THREADED_OPTIMIZATIONS?
- I wanted to also remove DISABLE_ADVANCE_SIMD=TRUE, but without it Cmake complains that my CPU doesn't support SSE 4.1 `#error PCSX2 requires compiling for at least SSE 4.1` (when my Ryzen 4500U actually does).  The only recent thing I found about it is this: https://forums.pcsx2.net/Thread-PCSX2-on-21-04-Not-working-so-far (but it's not answered).
