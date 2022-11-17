From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Thu, 17 Nov 2022 14:17:07 +0000
Message-ID: <168787.c1318704780@nixpkgs.nixlore.dev>
In-Reply-To: <168787@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#issuecomment-1318704780
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, thank you for pointing that out @FlorianFranzen, this is a bit of a :man_facepalming: moment. I'll create a PR to remove `vulkan-utils` and replace the input.

I'm not 100% sure, but based on https://github.com/linuxhw/hw-probe/commit/1d743ad838fa656864015292990b2d286d80b427 I think it may be used for glxgears / glxinfo / etc...

---

@linuxhw By the way, I think that this should be `vulkan-tools` in the [hw-probe installation instructions](https://github.com/linuxhw/hw-probe/blob/0c8b1f4a7369e390ca8dc476525e13fe9e517abc/INSTALL.md#recommends) as well:

It seems like [vulkan-utils](https://packages.debian.org/buster/vulkan-utils) (previously [KhronosGroup/Vulkan-LoaderAndValidationLayers](https://github.com/KhronosGroup/Vulkan-LoaderAndValidationLayers)?) is replaced by [vulkan-tools](https://packages.debian.org/buster/vulkan-tools) (or [KhronosGroup/Vulkan-Tools](https://github.com/KhronosGroup/Vulkan-Tools))
