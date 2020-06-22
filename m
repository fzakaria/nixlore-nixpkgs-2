From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Support virtio_scsi devices on nixos-generate-config
Date: Mon, 22 Jun 2020 19:46:05 +0000
Message-ID: <91316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91316
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Directly probe whether we have virtio scsi devices and if necessary, add a kernel module.

Addresses part of https://github.com/NixOS/nixpkgs/issues/91300

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91316
base-commit: 48faedc336be05f258c33f31313fcbedc0ca43c8
