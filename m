From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] vulkan-sdk: 1.3.236.0 -> 1.3.239.0
Date: Mon, 30 Jan 2023 19:24:49 +0000
Message-ID: <213631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213631
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Bumps to latest tags, check changelog: https://vulkan.lunarg.com/doc/sdk/1.3.239.0/linux/release_notes.html

- Rebased current patches

- Bumps vk-bootstrap to use Vulkan 1.1+ compatible headers.

###### Things done

Tested building `vulkan-tools`, which built `vulkan-headers`, `vulkan-loader`, and `glslang`. Building `vulkan-tools-lunarg` builds `vulkan-validation-layers`, that builds the spirv stack. I've built `vulkan-extension-layer` and `spirv-cross` and that closed the testing. All of this in `x86-64-linux`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213631
base-commit: f482bbe2081cb3e993490762bacbba04d18aa54a
