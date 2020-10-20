From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use the new zstd compression of kernel 5.9
Date: Tue, 20 Oct 2020 00:19:32 +0000
Message-ID: <101108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101108
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest major version 5.9 of the Linux kernel [brings us support for a zstd-compressed kernel and initrd image](https://kernelnewbies.org/Linux_5.9#Support_for_ZSTD_compressed_kernel.2C_ramdisk_and_initramfs). Apparently, zstd compressed things decompress much faster and can cut boot times substantially, hence it seems worthwhile for us to support this scheme. Currently we are using bzip2.

Unfortunately, I probably won't find time to work on this myself, but thought to open this issue to track progress.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101108
