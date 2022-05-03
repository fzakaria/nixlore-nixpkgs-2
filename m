From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vulkan: 1.2.198.0 -> 1.3.211.0
Date: Tue, 03 May 2022 01:51:22 +0000
Message-ID: <170366.c1115542275@nixpkgs.nixlore.dev>
In-Reply-To: <170366@nixpkgs.nixlore.dev>
References: <170366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170366#issuecomment-1115542275
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: Function called without required argument "pkgconfig" at /home/rick/.cache/nixpkgs-review/pr-171147/nixpkgs/pkgs/tools/graphics/vulkan-tools/default.nix:5, did you mean "pkg-config" or "pkgconf"?
> 
> also related?

I think it is--I think I should have used `pkg-config` rather than `pkgconfig`, even though it appears to work for me. Are you still having this issue @Mindavi ?
