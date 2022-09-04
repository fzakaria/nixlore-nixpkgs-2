From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-sdk: 1.3.224.0 -> 1.3.224.1
Date: Sun, 04 Sep 2022 17:46:21 +0000
Message-ID: <189290.c1236386771@nixpkgs.nixlore.dev>
In-Reply-To: <189290@nixpkgs.nixlore.dev>
References: <189290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189290#issuecomment-1236386771
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes) when naming your commits.

Hi Sandro, how are you?

This naming trend [didn't start with me](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/libraries/vulkan-headers/default.nix), but I could rename it to "vulkan-sdk", back to "vulkan-*", or if we go strictly by a real package name split it in multiple commits. Which one do you prefer?
 
> Also are you sure that the hashes did not change in some places?

Yes, each one of them, this bump is just a fix for the profiling layers, and does not add new functionality to the vulkan api. Lunarg probably bumps the version for maintaining their versioning assertion convention as seen in the Vulkan SDK White Paper. (We also have some versioning depending assertions here)
