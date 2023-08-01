From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3-cryptography 64bit -> 32bit cross
Date: Tue, 01 Aug 2023 09:56:23 +0000
Message-ID: <246534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246534
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `nix build nixpkgs/staging-next#pkgsCross.armv7l-hf-multiplatform.python3.pkgs.cryptography` on x86_64-linux [(log)](https://termbin.com/rstr)
2. `nix build nixpkgs/staging-next#pkgsCross.armv7l-hf-multiplatform.python3.pkgs.cryptography` on aarch64-linux [(log)](https://termbin.com/rb4v)

`nix build nixpkgs/staging-next#pkgsCross.aarch64-multiplatform.python3.pkgs.cryptography` on x86_64-linux works
`nix build nixpkgs/staging-next#pkgsCross.gnu64.python3.pkgs.cryptography` on aarch64-linux works

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246534
