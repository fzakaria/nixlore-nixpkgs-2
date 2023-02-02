From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rime-cli
Date: Thu, 02 Feb 2023 09:51:22 +0000
Message-ID: <214147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214147
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
A tool for rime IME to add vocabulary, which is a dependency of [coc-rime](https://github.com/tonyfettes/coc-rime).

Now
```sh
patchelf --set-interpreter "$(nix-build --no-out-link '<nixpkgs>' -A glibc)"/lib/ld-linux-*.so.* rime-cli
patchelf --set-rpath "$(nix-build --no-out-link '<nixpkgs>' -A glibc)/lib:$(nix-build --no-out-link '<nixpkgs>' -A json_c)/lib:$(nix-build --no-out-link '<nixpkgs>' -A librime)/lib" rime-cli
```
can make the program work.

**Metadata**

* homepage URL: <https://github.com/puddinging/rime-cli>
* source URL: <https://github.com/puddinging/rime-cli>
* license: apache
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214147
