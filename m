From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: .pc files should not contain /usr paths
Date: Fri, 31 Mar 2023 19:29:16 +0000
Message-ID: <224119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224119
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

We need to patch cuda's pkg-config files

### Steps To Reproduce
Steps to reproduce the behavior:
1. `❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#cudaPackages.cuda_cudart`
2. `❯ cat result/pkg-config/cudart-11.7.pc`
3. observe `cudaroot=/usr/local/cuda-11.7`

### Expected behavior

Paths relative to outputs

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224119
