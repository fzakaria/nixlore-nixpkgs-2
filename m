From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: 7.0.0 -> 7.7.0
Date: Tue, 20 Jul 2021 18:24:47 +0000
Message-ID: <130805.c883602430@nixpkgs.nixlore.dev>
In-Reply-To: <130805@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805#issuecomment-883602430
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130805` at 638b7232 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libvmi

  28 packages failed to build:

- collectd <https://gist.github.com/df4f5379652d51948498bed6f8fd0084>
- collectd-data <https://gist.github.com/8091e0acde84a3ad94c61a4b407e90a8>
- docker-machine-kvm <https://gist.github.com/25e4f69b1d6def1d0e01999536b6751e>
- docker-machine-kvm2 <https://gist.github.com/22ca9b3cf9ae9093f06d99faaf63ede5>
- gnome.gnome-boxes <https://gist.github.com/6d523d187ef1a0a7a412a1bf2228d0f9>
- haskellPackages.libvirt-hs <https://gist.github.com/23ec6ec28ba6fd49ea1bba47b31d2ecf>
- libguestfs <https://gist.github.com/63a832eae13cef91b4fb5fad9f22784c>
- libvirt <https://gist.github.com/d896e4e2dcf2b27f7551d37ba2c2ba91>
- libvirt-glib <https://gist.github.com/eb7ed8205d94b4b587ee624536446d83>
- minikube <https://gist.github.com/183a1d9c25042d770963c0aa997f403e>
- minishift <https://gist.github.com/a88ec722fe9771a99600f14632e92fd2>
- nixopsUnstable <https://gist.github.com/3e6fca0452819e08a73849732395407c>
- perl530Packages.SysVirt <https://gist.github.com/afa8bee47f40ae55918ff1c2e646d14e>
- perl532Packages.SysVirt <https://gist.github.com/968cb84e71fd2ce73ee30c0c4852bf68>
- python38Packages.guestfs <https://gist.github.com/884bb4c97d476e268d63fbda1d925de0>
- python38Packages.libvirt <https://gist.github.com/b6a6a7e5f21dc282062452d159b7b1e4>
- python39Packages.guestfs <https://gist.github.com/db016989bb8918a9529205b727cb8c88>
- python39Packages.libvirt <https://gist.github.com/93d279cefe7c885e57b7c14d50e651fe>
- rubyPackages.ruby-libvirt <https://gist.github.com/c2143e83e2a9849c90a324e179f03fc8> (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_2_6.ruby-libvirt <https://gist.github.com/09221d502ecda6c7162c82635ad7377c>
- rubyPackages_3_0.ruby-libvirt <https://gist.github.com/4e362ba28f6f499d78d42a0d78ffd6f9>
- terraform-full <https://gist.github.com/0360b6589a71d5f22d33bcdb3ba016d3>
- terraform-providers.libvirt <https://gist.github.com/412073ac0a020d16d444f3c1f9fae924>
- vagrant <https://gist.github.com/60b6947048daa85f9e700346e13f49b9>
- virt-manager <https://gist.github.com/773c87b767f0cf24cfdd8af84b15b26e>
- virt-manager-qt <https://gist.github.com/377b8ac18ff56907c1d3224834f010b4>
- virt-top <https://gist.github.com/4fa8782af6f402a3c1221da6edf4b131>
- virt-viewer <https://gist.github.com/3be0299287bf1ba73cbaaa618b7f2b6e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130805` at 638b7232 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- perl530Packages.SysVirt

  30 packages failed to build:

- collectd <https://gist.github.com/a9e920476763ef1948011cb725bb91e9>
- collectd-data <https://gist.github.com/b1850c9e666c416d9211ed79511d1203>
- diffoscope <https://gist.github.com/002a0b70c7f925250ea22634298939e6>
- docker-machine-kvm <https://gist.github.com/51e1a65fd37cc801d6cc3a7ba109cb70>
- docker-machine-kvm2 <https://gist.github.com/fff6e9684c37f32e07bc78e0d46a451b>
- gnome.gnome-boxes <https://gist.github.com/393488f1fcc5fe594d472ff759038d1f>
- haskellPackages.libvirt-hs <https://gist.github.com/ac0f7580c5406b6f53ee3abc57ba5626>
- libguestfs <https://gist.github.com/b2d97fbed05e763025f6043f575a8216>
- libvirt <https://gist.github.com/4ba9d6ac6f6713099a035c468882a711>
- libvirt-glib <https://gist.github.com/a4e262aa55f340c7a8494b0d357b4669>
- libvmi <https://gist.github.com/0a8ef6218ed158c2119f48853fd5a4b5>
- minikube <https://gist.github.com/00ff1a0e5fc46f543372ab3052a6d1ec>
- minishift <https://gist.github.com/0f93f95420dffdc191cfca701a898398>
- nixopsUnstable <https://gist.github.com/07dd746aa9c9d60105d327afef7dd04f>
- perl532Packages.SysVirt <https://gist.github.com/34086d73c30895a7ace590b211216ac8>
- python38Packages.guestfs <https://gist.github.com/4938beedaf493718d8ccc31cc89ab706>
- python38Packages.libvirt <https://gist.github.com/ee09629c161851fe502aa9ce2f7a7acc>
- python39Packages.guestfs <https://gist.github.com/4ea122b94a556e0f163def27a2b4f61d>
- python39Packages.libvirt <https://gist.github.com/a9b8b0226e848d05e92b3d43b875cf14>
- rubyPackages.ruby-libvirt <https://gist.github.com/29096604e9a3d5ddf7bf879fad3fa630> (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_2_6.ruby-libvirt <https://gist.github.com/b90169078eb2aa73d707aa80590bd11e>
- rubyPackages_3_0.ruby-libvirt <https://gist.github.com/1b236f4f321a18b9820fc26690ae96ed>
- terraform-full <https://gist.github.com/ad64670df08b990a78b10e90868d1eb0>
- terraform-providers.libvirt <https://gist.github.com/b2ec55f34904acbadd23753ecce1d2e5>
- vagrant <https://gist.github.com/8d4ee3868ab7c31a680aa6b71e478744>
- virt-manager <https://gist.github.com/c02cc4a9f07986ced52fb6d5859d3a2c>
- virt-manager-qt <https://gist.github.com/8c200e452e6804086081124bcee9fdc1>
- virt-top <https://gist.github.com/f724578360058b6ef3456c4b8fb95b9e>
- virt-viewer <https://gist.github.com/a29b140dbb9b6ceac5d1d38d35f6b201>
- virtlyst <https://gist.github.com/e71a5a051a450cfe03eb10d291a34423>

  7 suggestions:

- warning: unused-argument

Unused argument: `autoreconfHook`.
Near pkgs/development/libraries/libvirt/default.nix:2:16:
```
  |
2 | , makeWrapper, autoreconfHook, fetchpatch
  |                ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:63:3:
```
   |
63 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libvirt/default.nix:63:3:
```
   |
63 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libvirt/default.nix:52:5:
```
   |
52 |     ./0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/libvirt/default.nix:2:32:
```
  |
2 | , makeWrapper, autoreconfHook, fetchpatch
  |                                ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/libvirt/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl2;
   |     ^
```
- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/development/libraries/libvirt/default.nix:55:3:
```
   |
55 |   nativeBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
