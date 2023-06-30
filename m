From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Large binaries in the dev output of the linux kernel
Date: Fri, 30 Jun 2023 17:47:24 +0000
Message-ID: <240765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240765
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building the linux kernel, a dev output is automatically created, which contains a very large binary vmlinux (around 450MB in my case).
It seems that it is intentionally kept (see https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/os-specific/linux/kernel/manual-config.nix#L333 )
Is there any reason to keep such a large file in the closure ?

### Steps To Reproduce
Build a linux kernel

### Expected behavior
To ship only necessary kernel features and headers, without a 450MB file in the closure.

### Notify maintainers
@RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240765
