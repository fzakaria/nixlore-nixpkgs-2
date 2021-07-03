From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wayland-scanner: use for nativeBuildInputs
Date: Sat, 03 Jul 2021 16:00:16 +0000
Message-ID: <129151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129151
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```console
$ nix-build -A wayvnc -A wf-recorder -A cage -A sway -A tinywl -A weston -A libva -A libxkbcommon -A mesa -A wayland-utils -A wev -A wlsunset -A wob -A wshowkeys
/nix/store/5q7zmgxcwizl69qwgcv5ncrniv1i3ncb-wayvnc-0.4.0
/nix/store/km93hm94zmsmrd10qi2jcn4wkq05zxk7-wf-recorder-0.2.1
/nix/store/g1mcvi0v0k545x0hxcg0br7b12cxm32a-cage-0.1.4
/nix/store/0q7n7caxp1jjzrr0phdnq3l3sya95bpi-sway-1.6.1
/nix/store/zp3hyb50plxrjsslsvwg84p9dzv413za-tinywl-0.14.0
/nix/store/qfvbc88yhdvclbhvk64zfn3h9npsbaiy-weston-9.0.0
/nix/store/yq20s5wx89g1bzdlq2w8ihd687fj4l30-libva-2.12.0-dev
/nix/store/g8y2qfg3b5w60kddvy5s0knxdg63pln2-libxkbcommon-1.3.0
/nix/store/b9cpils284zs6svqmk1xxlfx5c9sbw8q-mesa-21.1.3
/nix/store/2d0vvzkarisfy5p9y9818sy7v32q8v6g-wayland-utils-1.0.0
/nix/store/lqd3i1k5n72jrm4fara6lyfd232dy66g-wev-1.0.0
/nix/store/swy1nmnyccjwlb0zzhj1fvns59f5a57b-wlsunset-0.2.0
/nix/store/ficj19v3wvyrg2q2fxfk4wwmrv16mp0s-wob-0.11
/nix/store/v6sbfkbf746crd20hagmpd3hs8cq05b9-wshowkeys-unstable-2020-03-29
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129151
base-commit: c5a4c4c68bf41465bfc784334fe31b7152ac1dbb
