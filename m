From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: support clang as -ccbin
Date: Tue, 27 Jun 2023 16:36:46 +0000
Message-ID: <240159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240159
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our `cudaPackages.cuda_nvcc` and `cudaPackages.cudatoolkit` set up environment variables that force nvcc to use a compatible backend compiler (`-ccbin`). Currently, we only maintain compatibility tables for gcc: https://github.com/NixOS/nixpkgs/blob/d3a2557f7c6ba2da80f919802259b7ecb6c98776/pkgs/development/compilers/cudatoolkit/versions.toml#L79

Certain projects, e.g. https://github.com/NixOS/nixpkgs/pull/235226 require that they be compiled with clang

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240159
