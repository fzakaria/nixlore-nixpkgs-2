From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Wed, 03 Feb 2021 02:41:10 +0000
Message-ID: <111570.c772174691@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-772174691
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the module I wrote. Unfortunately it was written before [freeform modules](https://nixos.org/manual/nixos/unstable/index.html#sec-freeform-modules) were a thing, so I rewrote it.

Still a work in progress and minimal testing, but this is what @karantan is asking for: [A **very** unopinionated PHP-FPM module for NixOS ](https://gist.github.com/aanderse/3344baef2c3b86c8a1e98e63bd9256ea). Maybe it belongs in NUR? Or maybe there is a way to reconcile the our very opinionated module with this very unopinionated module... Unlikely, but I'll mull it over.
