From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Vulkan 1.3.259 bullshittery
Date: Sat, 29 Jul 2023 00:02:56 +0000
Message-ID: <245954.r1553117413@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954#pullrequestreview-1553117413
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've cherry-picked your commits over nixpkgs-unstable, and built `vulkan-tools-lunarg` and `glslang` without issues.


PS: I still think we should have `vulkanPackages_sdk` (used for everything) and `vulkanPackages_latest` (for bleeding-edge, unstable, or wip packages). But meanwhile, I'm fine with bumpings like this one and patching build-systems to ignore vulkan-headers versions.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
