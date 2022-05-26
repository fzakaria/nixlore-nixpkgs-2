From: "ghishadow" <ghishadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lapce: 0.1.0 -> 0.1.1
Date: Thu, 26 May 2022 18:03:16 +0000
Message-ID: <174775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174775
X-GitHub-Login: ghishadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist


- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` lapce:

current version: 0.1.0
desired version: 0.1.1

###### Notify maintainers

maintainers: @Eliot00

###### Note for maintainers
- The window creation is switched from winit to druid, which fixed lots of keyboard bugs. so maybe require new dependencies and removal of many dependencies.
- arrow keys in terminal should be working now.
- vulkan part should be removed as it switched from Wgpu to OpenGL.

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174775
