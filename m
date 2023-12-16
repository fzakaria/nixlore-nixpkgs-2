From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bun crashes immediately
Date: Sat, 16 Dec 2023 14:58:42 +0000
Message-ID: <215517.c1858837705@nixpkgs.nixlore.dev>
In-Reply-To: <215517@nixpkgs.nixlore.dev>
References: <215517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215517#issuecomment-1858837705
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Baseline is built on "Nehalim" support, the non-baseline requires Haswell.

And Haswell is from 4th gen of Intel Core-i$whatever IIRC.

So for any older you probably need baseline. I also think, that nixpkgs should actually use the baseline, as that is much closer on the "do not optimize for a certain microarchitecture" than using haswell.

Alternatively build from source, really using no further micro-architecture related optimisations.
