From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide: Build against amdvlk
Date: Mon, 24 May 2021 19:08:31 +0000
Message-ID: <123262.c847270176@nixpkgs.nixlore.dev>
In-Reply-To: <123262@nixpkgs.nixlore.dev>
References: <123262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123262#issuecomment-847270176
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my NixOS box's `vulkaninfo` output:
```                                                                                                             
$  vulkaninfo | rg "GPU id :"
WARNING: lavapipe is not a conformant vulkan implementation, testing use only.
GPU id : 0 (AMD RADV POLARIS12 (ACO)):
GPU id : 1 (llvmpipe (LLVM 11.1.0, 256 bits)):
```
