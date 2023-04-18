From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix & update saleae logic 2 to 2.4.7
Date: Tue, 18 Apr 2023 18:59:36 +0000
Message-ID: <226905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226905
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- [saleae-logic-2: Fix "Error Connecting to Socket"](https://github.com/NixOS/nixpkgs/commit/ac1b5deba339478394fd4f8d0450116b757ce12c)
  The problem was it couldn't find `libcrypt.so.1` because `libxcrypt` now provides `libcrypt.so.2`
- [saleae-logic-2: 2.4.6 -> 2.4.7](https://github.com/NixOS/nixpkgs/commit/0fc68550d179aa57b06c3c83279b6469ba9fc93f)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226905
base-commit: 5d03b8ab84d3b664f6e9ec75a6b783e6b39d7d3b
