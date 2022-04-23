From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: init at 1.1.3
Date: Sat, 23 Apr 2022 18:51:09 +0000
Message-ID: <169882.r951100829@nixpkgs.nixlore.dev>
In-Reply-To: <169882@nixpkgs.nixlore.dev>
References: <169882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169882#pullrequestreview-951100829
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm, adding this package to my system adds the 64-bit layer:
```
VK_LAYER_OBS_vkcapture_64 (OBS Linux game capture) Vulkan version 1.2.135, layer version 1:
        Layer Extensions: count = 0
        Devices: count = 2
                GPU id = 0 (AMD RADV SIENNA_CICHLID)
                Layer-Device Extensions: count = 0

                GPU id = 1 (llvmpipe (LLVM 13.0.1, 256 bits))
                Layer-Device Extensions: count = 0
```

And adding it to the `wrapOBS` makes the new source available as expected:
![screenshot](https://user-images.githubusercontent.com/1368952/164941749-e9cb7ab8-877d-44e6-a4f9-f8d91ebe23f8.png)

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
