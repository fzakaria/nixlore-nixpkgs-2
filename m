From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Fri, 14 Jan 2022 14:43:57 +0000
Message-ID: <151902.c1013187256@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1013187256
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be worth trying with `WLR_RENDERER=vulkan` `VK_LAYER_PATH = "${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d"` instead of pixman?

Crashes with a similar error:
```
<<< Welcome to NixOS 22.05pre-git (x86_64) - tty2 >>>


machine login: alice (automatic login)


[alice@machine:~]$ sway
00:00:00.126 [wlr] [render/vulkan/renderer.c:1487] Could not match drm and vulkan device
00:00:00.126 [sway/server.c:79] Failed to create renderer

[alice@machine:~]$
```
