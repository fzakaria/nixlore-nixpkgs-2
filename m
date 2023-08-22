From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: User-mode Linux (UML)
Date: Tue, 22 Aug 2023 07:02:55 +0000
Message-ID: <250692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250692
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**An architectural port of the Linux kernel onto its own system call interface**

Namely, when the Liunx kernel source is compiled with `ARCH=um`, the result is an executable that boots inside the host Linux OS as a normal process. This is very helpful for Linux kernel/kernel module development/debugging.

To utilize its full feature, we'll also need some host-side clients, one of which is the UML Management Console Client (`uml_mconsole_client`).

**Metadata**

* homepage URL: https://www.kernel.org/doc/html/latest/virt/uml/user_mode_linux_howto_v2.html
* source URL: (the mainline Linux kernel project)
* license: gpl2
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250692
