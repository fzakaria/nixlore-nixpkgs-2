From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Fri, 11 Feb 2022 20:43:03 +0000
Message-ID: <158534.c1036605627@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1036605627
X-GitHub-Login: Gcenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The [Vulkan-Headers](https://github.com/KhronosGroup/Vulkan-Headers) and [Vulkan-Tools](https://github.com/KhronosGroup/Vulkan-Tools) repos have both tagged releases for the new SDK
>
> No, they do not. SDK releases are tagged sdk-<version>.

That’s no longer the case https://github.com/KhronosGroup/Vulkan-Headers/commit/1dace16d8044758d32736eb59802d171970e9448 v1.3.204

https://github.com/KhronosGroup/Vulkan-Tools/commit/bb32aa13d4920261b5086219028ef329605d0126 was a last min bug fix before v1.3.205 so better to just use v1.3.205
