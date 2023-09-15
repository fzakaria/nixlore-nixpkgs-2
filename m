From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.3 -> 3.12.5
Date: Fri, 15 Sep 2023 17:31:47 +0000
Message-ID: <255293.c1721620073@nixpkgs.nixlore.dev>
In-Reply-To: <255293@nixpkgs.nixlore.dev>
References: <255293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255293#issuecomment-1721620073
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TL;DR; `XDG_DATA_DIRS`

Ah, thanks, so that's how. I see now that any `systemPackage` with vulkan layers gets merged into `/run/current-system/sw/share/vulkan/implicit_layer.d`.

>  I guess we could put it into lib?

LGTM. And in another PR we can discuss how to add it to `programs.gamescope`. It could be `systemPackages`, could be appending to `programs.gamescope.env`, etc.
