From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa-demos is packaged "twice"
Date: Thu, 28 May 2020 12:38:16 +0000
Message-ID: <89109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89109
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have two Nixpkgs packages for [mesa-demos](https://gitlab.freedesktop.org/mesa/demos):
- [pkgs/tools/graphics/mesa-demos/default.nix](https://github.com/NixOS/nixpkgs/blob/6b227dd56faaf5466a023e827149fb2018b15f07/pkgs/tools/graphics/mesa-demos/default.nix) (cc @andersk)
- [pkgs/tools/graphics/glxinfo/default.nix](https://github.com/NixOS/nixpkgs/blob/6b227dd56faaf5466a023e827149fb2018b15f07/pkgs/tools/graphics/glxinfo/default.nix) (cc @abbradar)

This might be intentionally as `glxgears` only packages a subset of the demos and has much fewer dependencies. But I think we should at least document this and ideally also at least de-duplicate the `src` attribute (so that the versions always match).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89109
