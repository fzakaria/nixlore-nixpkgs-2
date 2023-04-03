From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] vulkan-sdk: 1.3.239 -> 1.3.243
Date: Mon, 03 Apr 2023 14:56:10 +0000
Message-ID: <224485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224485
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Bumps to the latest tags as seen in https://vulkan.lunarg.com/doc/sdk/1.3.243.0/linux/release_notes.html

- One of the GLSLANG patches needed to be rebased, I've included it, and added comments mentioning the upstream PR (https://github.com/KhronosGroup/glslang/pull/3067).

###### Things done

On an x86_64-linux: Tested building `vulkan-tools`, which built `vulkan-headers, vulkan-loader, spirv-headers, spirv-tools` and `glslang`. Building `vulkan-tools-lunarg` builds `vulkan-validation-layers`. I've built `vulkan-extension-layer`, then `spirv-cross` and finished by running `vkcube-wayland`.

I didn't test the `moltenvk` update (Cc @reckenrode).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224485
base-commit: 89ab0e405c1ca4bcc480f8ab1f0d740376e3ee09
