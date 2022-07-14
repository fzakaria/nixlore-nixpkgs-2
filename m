From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Eval fixes for cross-compilation
Date: Thu, 14 Jul 2022 18:47:35 +0000
Message-ID: <181497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181497
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fix evaluation of `nix-env -f . -qaP --attr pkgsCross.aarch64-multiplatform --out-path --show-trace` for a bunch of packages. It still doesn't fully evaluate, unfortunately.

Improves progress for https://github.com/NixOS/nixpkgs/issues/116207.

###### Things done

- Tried evaluating nixpkgs with the above function


Opening as draft for now since I'm still working at it, but I like sharing it already :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181497
base-commit: 73ab7efba024d4535eaeffc510e22882c54e663a
