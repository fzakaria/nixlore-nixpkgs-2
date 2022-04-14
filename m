From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: use disallowedRequisites to check forbidden requisites
Date: Thu, 14 Apr 2022 06:12:37 +0000
Message-ID: <168590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit uses the `disallowedRequisites` derivation attribute to
check the condition described in the comment above it: "avoid
reference to bootstrap tools".

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168590
base-commit: 6bb4f385131fe8f901f9e7cd0ebc57000e66befd
