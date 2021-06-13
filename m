From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencolorio: update to 2.x
Date: Sun, 13 Jun 2021 03:06:23 +0000
Message-ID: <126726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126726
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCIO 2.x is out now. As of version 2.93, Blender [requires it](https://developer.blender.org/rB1b4961b), and so color management is currently broken :(.

Since some apps (Krita?) seem to still use 1.x, it may be a good idea to continue providing that version (e.g. as opencolorio1). For reference, this is what Arch has done.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: opencolorio
current version: 1.1.1
desired version: 2.0.1

###### Notify maintainers

maintainers: @cillianderoiste

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126726
