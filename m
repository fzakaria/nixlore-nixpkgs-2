From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable RCU_LAZY where supported
Date: Tue, 16 May 2023 16:22:43 +0000
Message-ID: <232262.c1549986725@nixpkgs.nixlore.dev>
In-Reply-To: <232262@nixpkgs.nixlore.dev>
References: <232262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232262#issuecomment-1549986725
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other distros for reference
```
aports/testing/linux-asahi/config-asahi.aarch64:CONFIG_RCU_LAZY=y
void-packages/srcpkgs/linux6.2/files/arm64-dotconfig:CONFIG_RCU_LAZY=y
void-packages/srcpkgs/linux6.2/files/x86_64-dotconfig:CONFIG_RCU_LAZY=y
openSUSE/packages/k/kernel-source/kernel-default.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-obs-qa.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-docs.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-zfcpdump.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-syms.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-source.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-vanilla.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/dtb-armv6l.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-lpae.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-debug.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/dtb-riscv64.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/dtb-aarch64.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-64kb.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-kvmsmall.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-obs-build.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/kernel-pae.changes:    - RCU_LAZY=n
openSUSE/packages/k/kernel-source/dtb-armv7l.changes:    - RCU_LAZY=n
svntogit-packages/linux/trunk/config:CONFIG_RCU_LAZY=y
svntogit-packages/linux/repos/core-x86_64/config:CONFIG_RCU_LAZY=y
svntogit-packages/linux-zen/trunk/config:CONFIG_RCU_LAZY=y
svntogit-packages/linux-zen/repos/extra-x86_64/config:CONFIG_RCU_LAZY=y
svntogit-packages/linux-rt/repos/extra-x86_64/config:# CONFIG_RCU_LAZY is not set
svntogit-packages/linux-rt/trunk/config:# CONFIG_RCU_LAZY is not set
```

arch, void, and alpine enable it
