From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difference between plasma-integration, kwayland-integration and plasma-browser integration?
Date: Sun, 26 Dec 2021 23:41:45 +0000
Message-ID: <152293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When searching on https://search.nixos.org for "plasma integration" there are 2 different packages : `plasma-integration` and `plasma-browser-integration`. Looking further [in the repo](https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/plasma-5) to try and find a distinction, there's additionally a [`kwayland-integration`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/kwayland-integration.nix). To make matters even more confusing [`plasma-integration/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/plasma-5/plasma-integration/default.nix) requires `kwayland`

What are all these packages? Are they related? Aliases? Copies?

@ttuegel @bkchr would probably know more.

I don't know if `mkDerivation` allows adding a description, but that or a comment in the `.nix` files would be greatly appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152293
