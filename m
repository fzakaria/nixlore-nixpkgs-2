From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Wed, 11 Nov 2020 17:29:46 +0000
Message-ID: <102662.c725556250@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-725556250
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new evaluation is https://hydra.nixos.org/eval/1626139
It's quite a mass-rebuild, but only the linux ghc is affected by the `shadow` rebuild. So I don't think the more lenient timeout for ghc will be picked up by hydra this time either.
I'll intentionally create a ghc 884 rebuild on darwin to see if that causes hydra to pick up the updated timeout for the new drv.
