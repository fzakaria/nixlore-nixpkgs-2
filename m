From: "dsxmachina" <dsxmachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCV + Cuda won't build in 21.05
Date: Fri, 11 Jun 2021 19:51:53 +0000
Message-ID: <126623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126623
X-GitHub-Login: dsxmachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
OpenCV with Cuda won't build after upgrade to 21.05

**To Reproduce**
sudo nixos-rebuild switch


**Additional context**
Output of nixos-rebuild switch:
`applying patch /nix/store/2yss89z82w0cx2xg656ycgfv9cc9fqxs-cmake-don-t-use-OpenCVFindOpenEXR.patch
patching file cmake/OpenCVFindLibsGrfmt.cmake
applying patch /nix/store/330ilpxdrjbzdwbss7yjgnmy6qllyydj-cuda_opt_flow.patch
patching file opencv_contrib/cudaoptflow/CMakeLists.txt
Hunk #1 FAILED at 11.
1 out of 1 hunk FAILED -- saving rejects to file opencv_contrib/cudaoptflow/CMakeLists.txt.rej
builder for '/nix/store/pgsqv4as2z20nzfj51ywb4kqngbyg1fy-opencv-4.5.2.drv' failed with exit code 1
cannot build derivation '/nix/store/wahkk3knymasrmf1jazsd8mmhlk7313v-set-environment.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8wh2k5cxnqy0ki3vsypgfpk003s4qh8x-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/11wa2g30p7yjsz9jnfkc5pba0m5d0828-nixos-system-work-21.05.906.cedcf2565c6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/11wa2g30p7yjsz9jnfkc5pba0m5d0828-nixos-system-work-21.05.906.cedcf2565c6.drv' failed
`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.05.906.cedcf2565c6 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(someone): `"unstable-21.11pre294109.fbfb79400a0"`
 - channels(root): `"nixos-21.05.906.cedcf2565c6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126623
