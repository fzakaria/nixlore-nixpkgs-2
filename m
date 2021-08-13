From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Fri, 13 Aug 2021 10:36:32 +0000
Message-ID: <133258.c898363775@nixpkgs.nixlore.dev>
In-Reply-To: <133258@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#issuecomment-898363775
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working and ready for review now. A few notes:

- Fortran compilation is conditional, as we sacrifice SSE vectorisation for it
- Code generation and code compilation are separated now
- Compilation of at least the second derivation works in parallel
- Added missing eigen (was never in build inputs)
- CMake should be installed now and detectable by other CMake derivations
