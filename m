From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zbar: fix cross compilation
Date: Mon, 12 Jun 2023 10:31:52 +0000
Message-ID: <237330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237330
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit fixes cross compilation for zbar by adding `qtbase` to its `nativeBuildInputs`.

###### Things done

- Built on platform(s)
  - [x] aarch64-linux (cross from `x86_64-linux`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237330
base-commit: 979b4232b33873e4e52692e7d1d0ebadc87d0633
