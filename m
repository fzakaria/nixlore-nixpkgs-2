From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject fails to cross-compile (target: riscv64-linux) (host: x86_64-linux)
Date: Mon, 25 Jul 2022 19:18:39 +0000
Message-ID: <182735.c1194511324@nixpkgs.nixlore.dev>
In-Reply-To: <182735@nixpkgs.nixlore.dev>
References: <182735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182735#issuecomment-1194511324
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed here, I think: https://github.com/NixOS/nixpkgs/pull/177538/files#diff-72110a68bbdf65e58f54cc82fa60abcfca8466e16a641466866828105b16e887. But now something else is broken again in staging-next (perlPackages.ModuleBuild got introduced as a dependency somewhere) which is fixed in staging, so either try staging or wait for a bit still :).

I'm trying to keep up, but it's a bit hard to keep cross always green. @Artturin has been doing a lot of great work lately
