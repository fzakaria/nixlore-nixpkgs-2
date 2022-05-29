From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux.stdenv: revert gcc11 update for x86_64-linux
Date: Sun, 29 May 2022 18:08:39 +0000
Message-ID: <175319.c1140498225@nixpkgs.nixlore.dev>
In-Reply-To: <175319@nixpkgs.nixlore.dev>
References: <175319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175319#issuecomment-1140498225
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The list you posted in matrix https://gist.github.com/cab404/96259f25450d778e744108c0ea9bfaa8
> 
> All the hardened kernel kernel modules can be ignored, they are constantly broken.
> 
> Only 150 breakages for such a change is IMO very good work. No reason to revert that bump a month later. I'd suggest to rather fix the broken packages from that list you personally care about.

That’s 150 top-level ones. I’ve dropped every "Dependency failed" from that list, and everything except x86_64 — here’s a complete list of everything (1424 packages) broken in that PR https://hydra.nixos.org/eval/1756238#tabs-now-fail
