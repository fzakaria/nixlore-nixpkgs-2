From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgpg-error fails to cross-compile
Date: Fri, 19 Jun 2020 02:48:23 +0000
Message-ID: <91016.c646404879@nixpkgs.nixlore.dev>
In-Reply-To: <91016@nixpkgs.nixlore.dev>
References: <91016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91016#issuecomment-646404879
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[clever@amd-nixos:~/apps/nixpkgs-gpg]$ git bisect log
git bisect start
# bad: [f7214facbf5668e2957fd763041b6a4ef990a10b] Merge pull request #74487 from oxalica/cargo-insta
git bisect bad f7214facbf5668e2957fd763041b6a4ef990a10b
# good: [45e01e508a792077c77067467e07bce757932fb6] Merge pull request #78716 from Ma27/bump-matrix-synapse
git bisect good 45e01e508a792077c77067467e07bce757932fb6
# good: [44e56c2503d0bfa60e200f9a0dfc1c12d0219b28] kmon: 1.0.0 -> 1.0.1
git bisect good 44e56c2503d0bfa60e200f9a0dfc1c12d0219b28
# good: [8a2688fbdbed0fd16f8f8644d3f4a6b9e993b41c] python3Packages.google-cloud-iot: 0.3.0 -> 0.3.1
git bisect good 8a2688fbdbed0fd16f8f8644d3f4a6b9e993b41c
# good: [0f114432d4a9399e0b225d5be1599c7ebc5e2772] Merge pull request #89193 from zowoq/minikube
git bisect good 0f114432d4a9399e0b225d5be1599c7ebc5e2772
# good: [9dd9bc7bcc2a54f7dc0cb23cef701439dfb9d0ca] linux: fix kernel config options
git bisect good 9dd9bc7bcc2a54f7dc0cb23cef701439dfb9d0ca
# bad: [6857bccf12e1b55b75e22342368feef22c78d7b9] Merge #89438: firefox updates (into staging-next)
git bisect bad 6857bccf12e1b55b75e22342368feef22c78d7b9
# good: [3437d3c64fd7578651d2695f9c43b4c972dfa9a5] Merge pull request #90154 from adisbladis/gimp-2_10_20
git bisect good 3437d3c64fd7578651d2695f9c43b4c972dfa9a5
# bad: [3b3d4f9dbef0e9c7258f1f66c55bdf07d6ef22b6] python: trimesh: 3.6.38 -> 3.6.43
git bisect bad 3b3d4f9dbef0e9c7258f1f66c55bdf07d6ef22b6
# bad: [5322686d537e30cd11c2bf135edb41578e570108] mailman: 3.3.0 -> 3.3.1
git bisect bad 5322686d537e30cd11c2bf135edb41578e570108
```
no skips in my log
but ive hit a stdenv rebuild, and need to head to bed
