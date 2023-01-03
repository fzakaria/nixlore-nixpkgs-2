From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nmh: init at 1.7.1
Date: Tue, 03 Jan 2023 06:02:29 +0000
Message-ID: <208848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208848
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

These tools are mainly useful for writing scripts that manipulate `claws-mail`'s mail folders.  I doubt anybody uses `nmh` to read their email anymore, and most other mail systems have migrated to `qmail`'s `maildir` format.

Personally, I use mostly `notmuch`, but still occasionally launch `claws-mail`, so I keep my mail in `notmuch`-indexed `nmh` folders.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208848
base-commit: ca50dac040483147bafaabc496db9bdab2d1d440
