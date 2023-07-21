From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: 1475 -> 1495, yuzu-ea: 3702-> 3754
Date: Fri, 21 Jul 2023 11:51:26 +0000
Message-ID: <243304.c1645460759@nixpkgs.nixlore.dev>
In-Reply-To: <243304@nixpkgs.nixlore.dev>
References: <243304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243304#issuecomment-1645460759
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 3764, they changed the `VulkanMemoryAllocator` to depend on an unreleased commit `3d23bb07e375ecabad0ad2e53599861be77310e3`.

So the additions that this PR will have to cover is the upcoming Vulkan and Spirv bump, the tzdata pre-download, and (if you update to 3764) a new yet unreleased VulkanMemoryAllocator.
