From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: 9.0 -> 9.2
Date: Thu, 03 Jun 2021 05:02:30 +0000
Message-ID: <125452.c853563964@nixpkgs.nixlore.dev>
In-Reply-To: <125452@nixpkgs.nixlore.dev>
References: <125452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125452#issuecomment-853563964
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125452` at 16c2003c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sambaFull <https://gist.github.com/091a6f45d9e0b4f78834e927af8df326> (samba4Full)

  1 package skipped due to time constraints:

- bareos

  7 packages built successfully:

- glusterfs
- libvmi
- qemu_full
- qemu_xen (qemu_xen_4_10)
- qubes-core-vchan-xen
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

  7 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/filesystems/glusterfs/default.nix:66:10:
```
   |
66 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/filesystems/glusterfs/default.nix:66:10:
```
   |
66 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/filesystems/glusterfs/default.nix:66:10:
```
   |
66 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/filesystems/glusterfs/default.nix:66:10:
```
   |
66 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/filesystems/glusterfs/default.nix:66:10:
```
   |
66 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/filesystems/glusterfs/default.nix:66:10:
```
   |
66 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/filesystems/glusterfs/default.nix:66:10:
```
   |
66 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125452` at 16c2003c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libvmi
- qemu_xen
- qemu_xen_4_10
- qubes-core-vchan-xen

  1 package failed to build:

- sambaFull <https://gist.github.com/845f15e1ca7adc62cd347a0ceb32e143> (samba4Full)

  1 package skipped due to time constraints:

- bareos

  2 packages built successfully:

- glusterfs
- qemu_full

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
