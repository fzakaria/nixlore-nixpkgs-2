From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Wed, 01 Jun 2022 00:43:33 +0000
Message-ID: <168092.c1142894480@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1142894480
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still need to figure out the issue pointed by @poita66. I have added `nftables` as a build input (tried both native and the "normal") and the error still persists. But maybe I need to wrap the `warp-svc` as done on `tailscale`. Will update you soon.

UPDATE: Effectively, `warp-svc` needs to be wrapped. With that, the error is gone.
