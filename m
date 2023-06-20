From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_1.cudatoolkit: Fix build failure over missing QT dependencies
Date: Tue, 20 Jun 2023 18:55:09 +0000
Message-ID: <238341.c1599343732@nixpkgs.nixlore.dev>
In-Reply-To: <238341@nixpkgs.nixlore.dev>
References: <238341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238341#issuecomment-1599343732
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:Dessix/nixpkgs/dev/dessix/fix-cuda-12.1-build#cudaPackages_12.cudatoolkit`
- [ ] `❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:Dessix/nixpkgs/dev/dessix/fix-cuda-12.1-build#cudaPackages_12.nsight_compute`
  - `> error: auto-patchelf could not satisfy dependency libQt6WlShellIntegration.so.6 wanted by /nix/store/lvmazmjq3cibdmb8y2204gj5wbajh9is-nsight_compute-2022.4.1.6/nsight-compute/2022.4.1/host/linux-desktop-glibc_2_11_3-x64/Plugins/wayland-shell-integration/libwl-shell-plugin.so`

🤔 let's merge, and then fix `cudaPackages_12.nsight_compute` when we get to removing the vendored stuff?
