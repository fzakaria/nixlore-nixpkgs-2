From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] glibc: 2.35-224 -> 2.37-8
Date: Wed, 29 Mar 2023 06:30:04 +0000
Message-ID: <188492.c1488017100@nixpkgs.nixlore.dev>
In-Reply-To: <188492@nixpkgs.nixlore.dev>
References: <188492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1488017100
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, just updated to 2.37 which doesn't seem to have much breakage API-wise. Rebased `upstream/staging` from last evening into this branch and ensured that all fixes that are now on this branch are still valid.
After that I managed to build quite much, i.e. I got to `chromium`, `firefox`, `postgresql`, `kubernetes` (for go stuff) and a simple VM test. I'll need to check if @zhaofengli's comment is still relevant and find a solution for it, await one round of Hydra to check if I have missed something obvious (even though https://hydra.nixos.org/eval/1789260 with 101317 succeeding vs 7082 failing looked quite promising already) and then we could discuss if we want to merge it before the staging freeze (cc @vcunat @RaitoBezarius @mweinelt @trofi )
