From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Wed, 22 Mar 2023 17:48:04 +0000
Message-ID: <222236.c1480008760@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1480008760
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not upscaled, it's a screenshot from a higher dpi screen. It looks that bad in real life.
I'll turn off the option for now to resolve this, but:
1. If this fixes it on the laptop (195dpi) *but makes the external screens worse* (223DPI), then these 2 PRs introduced a problem since rendering worked well on both screens before #194594 
2. If this fixes it on the laptop *and the external screens*, then this option should be inverted because it makes no sense that `fonts.optimizeForVeryHighDPI.enable = true` makes things worse on high DPI screens. This wasn't the case with `hardware.hidpi.enable = true`.
