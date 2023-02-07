From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Tue, 07 Feb 2023 17:00:48 +0000
Message-ID: <214356.c1421108812@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1421108812
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing `SIGILL` running `zig build` on #215151 with zig 0.10.1 in nixpkgs on an i7-7500U (7th gen Kaby Lake). Build succeeds with upstream release build from https://ziglang.org/download/. Is this the same bug?
