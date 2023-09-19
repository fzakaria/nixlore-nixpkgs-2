From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Tue, 19 Sep 2023 09:09:49 +0000
Message-ID: <199660.c1725119541@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1725119541
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but I suspect that it's "stabilized" to the point that changing the default output format won't be accepted. Cross-ref: [NixOS/nix#7690](https://github.com/NixOS/nix/pull/7690)

Yes, that PR did implement support for SRI hashes in `nix-hash`, which is why I mentioned it as a quick way to do conversions to/from SRI.

I wasn't necessarily referring to it specifically, in the context of updating tools' defaults, though I guess it could make sense, esp. if it's called by `nix-prefetch-url` etc.
Worst case, I submit a PR, discussion happen, and it's rejected.
