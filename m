From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: workaround pending #192668
Date: Thu, 05 Jan 2023 11:27:40 +0000
Message-ID: <209148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

To prevent ISO image build failures, we must include powerpc64le in badPlatforms until one of these things happens:

  1. `linux-kernels.nix` sets `linux_default` to 5.19 or later

  2. #192668 is merged

This is a stopgap measure in the meantime.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209148
base-commit: 6124309e748a26489a99ac3c180eb32baddb6297
