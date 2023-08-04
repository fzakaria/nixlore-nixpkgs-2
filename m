From: "TECHNOFAB11" <TECHNOFAB11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: k0s
Date: Fri, 04 Aug 2023 18:00:34 +0000
Message-ID: <247158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247158
X-GitHub-Login: TECHNOFAB11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

"k0s - The Zero Friction Kubernetes"
Combines multiple components of Kubernetes into a single small binary.

**Metadata**

* homepage URL: https://k0sproject.org
* source URL: https://github.com/k0sproject/k0s
* license: Apache License 2.0
* platforms: as far as I can see unix, linux, darwin


I quickly tried to package it using buildGoModule but this seems to be more complicated than that (they use docker and extremely hard to read Makefiles to build) because a simple `go build .` fails aswell. Not sure if it's a good idea to just create a derivation which calls make as this needs docker etc. which isn't quite the nix way :D
Ideas welcome :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247158
