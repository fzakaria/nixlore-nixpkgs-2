From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 14 Sep 2021 09:41:29 +0000
Message-ID: <135477.c918988684@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-918988684
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone aware of another blocker?  https://hydra.nixos.org/eval/1704286?compare=1704246

There's still quite a lot regressions from `python3.pkgs` updates, and quite a fraction of *-darwin builds haven't finished yet (quarter of x86, most of aarch64)... but I think it might be all OK-ish to merge, as this iteration has been quite long already.  _I can fixup that mass issue from my previous comment._
