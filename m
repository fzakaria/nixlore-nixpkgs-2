From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Sun, 01 Jan 2023 23:54:17 +0000
Message-ID: <208685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

ath9k-htc-blobless-firmware: init at 1.4.0

This firmware is completely open source with no blobs, which is quite rare in the wifi world.  Wifi chips have their own dedicated general-purpose CPUs.  This source code allows you to see what those CPUs are doing and modify their behavior.

When the upstream repository was created in 2013, "open source firmware" meant "firmware which is open source".  In 2023 that is no longer  he generally accepted [definition], so I have chosen an unambiguous adjective (whose meaning has remained stable for decades) to use in the pname.

I am using firmware built from this expression on my daily driver laptop.

[definition]: https://web.archive.org/web/20221209121315/https://www.opencompute.org/projects/open-system-firmware#:~:text=Another,allows%20it

###### Things done

- Built on platform(s)
  - [x] x86_64-linux (both versions)
  - [x] powerpc64le-linux (`enableUnstable=true`)
  - [x] aarch64-linux (`enableUnstable=true`)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208685
base-commit: e4c295a77d2b86bfb4526354ebd66535daad4003
