From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] Vulkan updates
Date: Sat, 29 Apr 2023 13:40:24 +0000
Message-ID: <228870.c1528791720@nixpkgs.nixlore.dev>
In-Reply-To: <228870@nixpkgs.nixlore.dev>
References: <228870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228870#issuecomment-1528791720
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not how we usually handle Vulkan-* things. Only Yuzu depends on it, and we just override it for Yuzu.

But, the only benefit from keeping this SDK-strict, is not changing the hash so frequently. So I'm not opposed to changing it, just stating the obvious here.
