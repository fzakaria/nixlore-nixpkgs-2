From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] colordiff: use w3m-batch instead of w3m
Date: Sat, 13 Aug 2022 05:43:06 +0000
Message-ID: <186387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186387
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

colordiff uses w3m at build time to format its documentation.  Let's use w3m-batch instead to avoid dragging in all of gtk3.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186387
base-commit: 6aeb44c32e7260377cfdf8615a87ac3bd7b29437
