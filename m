From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Tue, 19 Sep 2023 08:15:20 +0000
Message-ID: <199660.c1725035106@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1725035106
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-prefetch-url` and others emit base32 by default. [...] IMO it's good to start with such places, as base32 is certainly the worst part here.

Agreed!  I've started a list of which tools (still) use the nix32 encoding as their default (or only) option, and I plan to submit PRs eventually.

Probably not in the very-near future though: I'm not home for some days, and may be quite busy when I come back.

> An the `nix` command is officially still experimental. [...]  (Ideally making the `nix` command officially stable, at least some parts of it.)

`nix hash` is indeed not stabilized (see NixOS/nix#8876) but `nix-hash` has been for a while, as far as I can tell?
