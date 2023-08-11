From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Fri, 11 Aug 2023 14:36:03 +0000
Message-ID: <245757.c1674896687@nixpkgs.nixlore.dev>
In-Reply-To: <245757@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#issuecomment-1674896687
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks pretty good. Only the `sha256` has to be changed to `hash` the rest of my comments are just nits.
> 
> I can't cross compile the derivation to aarch64. Idk if that's important to you.

The source code is x86 specific. I have changed `meta.platforms` to reflect this. Thanks for the comment.

Edit (24.August): Also the compilation on x86-darwin did have some problems. Now `platforms` does state `x86_64-linux`.
