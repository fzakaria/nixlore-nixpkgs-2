From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 18 Sep 2021 13:48:20 +0000
Message-ID: <130441.c922278984@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922278984
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, iirc that was Nilkas' theory as well. Adding `gmp` to `buildInputs` (should maybe be `nativeBuildInputs`?) may be save to add in conjunction with `disallowedRequisites` to prevent `gmp` from leaking into the resulting GHC.

Can maybe look into this later after I've finished compiling GHCJS :p
