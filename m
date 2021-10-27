From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ocamlPackages.piaf: init 0.1.0
Date: Wed, 27 Oct 2021 11:15:48 +0000
Message-ID: <143129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* ocamlPackages.gluten: init 0.2.1
* ocamlPackages.gluten-lwt: init 0.2.1
* ocamlPackages.gluten-lwt-unix: init 0.2.1
* ocamlPackages.piaf: init 0.1.0

## Notes

`gluten-mirage` and `gluten-async` is not included because it is broken in this release. ~~On a next working release I may include it.~~

To test versions:
```
NIX_PATH=$HOME/git/ nix-shell -p  \
    ocaml-ng.ocamlPackages_4_13.findlib \
    ocaml-ng.ocamlPackages_4_13.gluten \
    ocaml-ng.ocamlPackages_4_13.gluten-lwt \
    ocaml-ng.ocamlPackages_4_13.gluten-lwt-unix \
    ocaml-ng.ocamlPackages_4_13.piaf \
    --run 'ocamlfind list' \
    | grep -e gluten -e gluten-lwt -e gluten-lwt-unix -e piaf
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143129
base-commit: b45eb36bb3af52d3e7964a06d379ae2d3d036719
