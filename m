From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] vulkan-sdk: 1.3.231.0 -> 1.3.236.0
Date: Fri, 16 Dec 2022 11:26:54 +0000
Message-ID: <206384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206384
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE**: I've cherry-picked the commit from https://github.com/NixOS/nixpkgs/pull/206364, so it would be cool to review+merge it first, and then I drop the commit here.

###### Description of changes

- Bumps to latest tags, check changelog: https://vulkan.lunarg.com/doc/sdk/1.3.236.0/linux/release_notes.html

- One of the patches of https://github.com/NixOS/nixpkgs/pull/201747 were upstreamed and now removed.

###### Things done

Tested building `vulkan-tools`, which built `vulkan-headers`, `vulkan-loader`, and `glslang`. Building `vulkan-tools-lunarg` builds `vulkan-validation-layers`, that builds the spirv stack. I've built `vulkan-extension-layer` and that closed the testing. All of this in `x86-64-linux`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206384
base-commit: c1647c1068714a0133c53704515943fc1c9cfb97
