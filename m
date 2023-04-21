From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: delete the NIX_COREFOUNDATION_RPATH sledgehammer
Date: Fri, 21 Apr 2023 19:07:09 +0000
Message-ID: <226048.c1518234996@nixpkgs.nixlore.dev>
In-Reply-To: <226048@nixpkgs.nixlore.dev>
References: <226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226048#issuecomment-1518234996
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you.

I'm unsure how to interpret the results: there are thousands of "newly failing" jobs, but they seem to be timeouts. I used "compare to..." to compare with "aarch64-darwin", giving me

https://hydra.nixos.org/eval/1793921?compare=aarch64-darwin&full=0

The result is 130 "newly failing", but the few I sampled were also timeouts.
