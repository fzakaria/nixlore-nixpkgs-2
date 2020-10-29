From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Julia: reinit at latest
Date: Thu, 29 Oct 2020 20:59:59 +0000
Message-ID: <98043.c719018951@nixpkgs.nixlore.dev>
In-Reply-To: <98043@nixpkgs.nixlore.dev>
References: <98043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98043#issuecomment-719018951
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I followed the basic setup instructions for cachix and then did a
> 
> ```
> nix-build . -A julia.buildInputs | cachix push r-burns
> ```
> 
> I haven't used cachix before but hopefully I did that right and it can be of some assistance

Luckily that product is excellently built (:green_heart: `@domenkozar` ) and I think you did it correctly, so thanks for effort. However I can't verify I got your llvm build. Unfortunately even if it would have worked I don't know how would I go about and fix the issue described in @matklad's comment. I'm also not as motivated as (I think) you are or as I was a while ago.. Sorry.
