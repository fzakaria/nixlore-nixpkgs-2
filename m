From: "abdelq" <abdelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings terminated by signal SIGSEGV
Date: Sun, 15 May 2022 03:25:17 +0000
Message-ID: <171361.c1126851530@nixpkgs.nixlore.dev>
In-Reply-To: <171361@nixpkgs.nixlore.dev>
References: <171361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171361#issuecomment-1126851530
X-GitHub-Login: abdelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
find library=libEGL.so.1 [0]; searching
    search path=/nix/store/dh82g04aigzpkx1777zxai1sm6fgz5fd-pipewire-0.3.51-jack/lib               (LD_LIBRARY_PATH)
    trying file=/nix/store/dh82g04aigzpkx1777zxai1sm6fgz5fd-pipewire-0.3.51-jack/lib/libEGL.so.1
    search path=... (RUNPATH from file /nix/store/041cbywg8gl0pini28dkvky0awr2akkn-nvidia-settings-510.68.02/lib/libnvidia-gtk3.so.510.68.02)
    trying file=/nix/store/9nyx7b6hz5adnbdd6rhgz68jywfp1zss-cairo-1.16.0/lib/libEGL.so.1
    trying file=/nix/store/0dd91b1ljj30nb1izbgcyq3np4lsp8m3-pixman-0.38.4/lib/libEGL.so.1
    trying file=/nix/store/y1ifzmrmfrl04xss0h8pqx1fkx7gylzx-fontconfig-2.13.94-lib/lib/libEGL.so.1
    trying file=/nix/store/486nv7nxzl9cd7zsjf28xspj7bbchshd-freetype-2.12.0/lib/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/glibc-hwcaps/x86-64-v3/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/glibc-hwcaps/x86-64-v2/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/tls/x86_64/x86_64/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/tls/x86_64/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/tls/x86_64/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/tls/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/x86_64/x86_64/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/x86_64/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/x86_64/libEGL.so.1
    trying file=/nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/libEGL.so.1
...
calling init: /nix/store/6qkc1lyfaqx3h5l3gs0xhmq6nc9v9wgg-libglvnd-1.4.0/lib/libEGL.so.1
...
calling init: /nix/store/s1hcp4n0k7s978fq2savk3nv8886xjw6-nvidia-x11-510.68.02-5.17.5/lib/libEGL_nvidia.so.0
...
calling init: /nix/store/56jjbrm8iczyvrfv9z3jvlkpxpfifpjb-mesa-22.0.2-drivers/lib/libEGL_mesa.so.0
```
