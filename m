From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve-ng: add to top-level packages
Date: Thu, 03 Nov 2022 02:21:24 +0000
Message-ID: <196646.c1301571391@nixpkgs.nixlore.dev>
In-Reply-To: <196646@nixpkgs.nixlore.dev>
References: <196646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196646#issuecomment-1301571391
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth: I created an upstream issue here documenting what I know: https://github.com/aristanetworks/nix-serve-ng/issues/13

The short answer is that I think macOS should be disabled as a supported platform for `nix-serve-ng` until that issue is resolved.  I'm unaware of a workaround, but I believe the issue is with `hsc2hs` itself and not the choice of C compiler (although I might be not understanding what you're suggesting)
