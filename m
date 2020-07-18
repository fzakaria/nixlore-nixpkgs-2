From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Group packages by language/builder via dummy maintainer"
Date: Sat, 18 Jul 2020 07:48:20 +0000
Message-ID: <93394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93394
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Ignorable calculation error:
DeserializeError(Error("EOF while parsing a value", line: 1, column: 0))
```

`ofborg` seems to be broken when looking for maintainers for go and rust.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93394
base-commit: effb57d3957b2af122cfbf53b4caffe10054246d
