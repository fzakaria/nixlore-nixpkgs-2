From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 02:59:06 +0000
Message-ID: <158534.c1041045043@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1041045043
X-GitHub-Login: Gcenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I pushed a couple of commits to enable vulkan-loader to build on Darwin, which is a dependency of vkd3d and needed for Wine to support Vulkan on Darwin.
> 
> @Ralith Let me know if I should change my approach. I propagated the MoltenVK dependency because seemed like the easiest way to minimize the impact of enabling Darwin support in other packages that support MoltenVK upstream (but have it disabled currently in nixpkgs).

The Vulkan-loader isn’t a build dep for vkd3d on macOS it straight used MoltenVK

vkd3d is mostly useless on macOS anyway, only currently used for WineD3D Vulkan for dx10/11 64Bit not DX12
