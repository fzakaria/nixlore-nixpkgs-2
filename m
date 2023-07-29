From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Vulkan 1.3.259 bullshittery
Date: Sat, 29 Jul 2023 18:50:46 +0000
Message-ID: <245954.c1656833983@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954#issuecomment-1656833983
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As maintainer, I oppose exclusively packaging non-SDK releases of the Vulkan stack. I am less strongly opposed to packaging both, but as far as I can tell it is unnecessary to do so.

> Once again, please stop with the "non stable" thing.

[Guidance from upstream](https://github.com/KhronosGroup/Vulkan-ValidationLayers/issues/6183#issuecomment-1648405401) is clear:
> Note: Marked version releases have undergone thorough testing but do not imply the same quality level as SDK tags.

This is illustrated by the erratic tagging we just observed. Further, there is little to no evidence of a genuine requirement (i.e. not a spuriously strict version bound) from any package for non-SDK versions.
