From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: jit support
Date: Thu, 03 Jun 2021 06:32:46 +0000
Message-ID: <125260.c853607174@nixpkgs.nixlore.dev>
In-Reply-To: <125260@nixpkgs.nixlore.dev>
References: <125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125260#issuecomment-853607174
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the majority of the users don't need JIT support for the few Ruby applications they use. A good example for that is what made me notice [the issue](https://github.com/NixOS/nixpkgs/issues/89445) and open https://github.com/NixOS/nixpkgs/pull/90151 initially. My only real ruby package on my system is `asciidoctor` which is popular a bit I think and IMO the average user will prefer the reduced closure size in exchange for a possible performance increase.

I upvote @dasJ's idea, we won't use `recurseIntoAttrs` so it won't be a big burden for Hydra IMO.
