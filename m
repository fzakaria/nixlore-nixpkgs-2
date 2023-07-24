From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: build123d
Date: Mon, 24 Jul 2023 22:55:58 +0000
Message-ID: <245258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245258
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> Build123d is a python-based, parametric, boundary representation (BREP) modeling framework for 2D and 3D CAD. [...] Build123d could be considered as an evolution of [CadQuery](https://cadquery.readthedocs.io/en/latest/index.html).

As a descendant of cadquery, build123d is based on the same "OCP" Python bindings of the C++ Open Cascade geometry kernel. These are incredibly difficult to package, especially for someone with little Python (let alone nixpkgs Python) background. They are customarily distributed by upstream as precompiled binaries. Several previous attempts at packaging OCP have been made for cadquery; see https://github.com/NixOS/nixpkgs/issues/222736 for context.

I've attempted this in https://github.com/marcus7070/cq-flake/pull/42, but got stuck at an infinite recursion in the Nix expression which I haven't been able to track down.

**Metadata**

* homepage URL: https://build123d.readthedocs.io/en/latest/
* source URL: https://github.com/gumyr/build123d
* license: Apache-2.0
* platforms: unix, darwin(?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245258
