From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.3 -> 3.12.5
Date: Fri, 15 Sep 2023 17:03:58 +0000
Message-ID: <255293.c1721589777@nixpkgs.nixlore.dev>
In-Reply-To: <255293@nixpkgs.nixlore.dev>
References: <255293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255293#issuecomment-1721589777
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I still don't know exactly how it is that "vulkan"/`vulkaninfo` knows to look there...

https://github.com/KhronosGroup/Vulkan-Loader/blob/d40385b1748ae5270fcab18c5aae1a2e5a301465/docs/LoaderLayerInterface.md#linux-layer-discovery

TL;DR; `XDG_DATA_DIRS`
