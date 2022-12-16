From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools-lunarg: fix CMake include path
Date: Fri, 16 Dec 2022 11:49:43 +0000
Message-ID: <206364.r1220733704@nixpkgs.nixlore.dev>
In-Reply-To: <206364@nixpkgs.nixlore.dev>
References: <206364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206364#pullrequestreview-1220733704
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
╭─pedrohlc at desktop in /home/pedrohlc/.cache/nixpkgs-review/pr-206364
╰─λ cat ./results/vulkan-tools-lunarg/etc/vulkan/explicit_layer.d/VkLayer_demo_layer.json
{
  "file_format_version": "1.1.0",
  "layer": {
    "name": "VK_LAYER_LUNARG_demo_layer",
    "type": "GLOBAL",
    "library_path": "/nix/store/4p000zpdgwzsiazkwm56dm44a4a279nl-vulkan-tools-lunarg-1.3.231.0/lib/libVkLayer_demo_layer.so",
    "api_version": "1.3.231",
    "implementation_version": "1",
    "description": "LunarG Validation Layer Factory Layer",
    "instance_extensions": [
      {
        "name": "VK_EXT_debug_report",
        "spec_version": "6"
      }
    ],
    "device_extensions": [
      {
        "name": "VK_EXT_debug_marker",
        "spec_version": "4",
        "entrypoints": [
          "vkDebugMarkerSetObjectTagEXT",
          "vkDebugMarkerSetObjectNameEXT",
          "vkCmdDebugMarkerBeginEXT",
          "vkCmdDebugMarkerEndEXT",
          "vkCmdDebugMarkerInsertEXT"
        ]
      }
    ]
  }
}
```

LGTM...

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
