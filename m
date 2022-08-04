From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Thu, 04 Aug 2022 12:43:52 +0000
Message-ID: <181819.c1205206398@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1205206398
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulkan applications don't work:
```
0118:err:vulkan:__wine_create_vk_instance_with_callback Failed to create instance, res=-9
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support V
ulkan.
ERROR at c:\j\msdk\build\khronos-tools\repo\vulkaninfo\vulkaninfo.h:665:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVE
R
```
